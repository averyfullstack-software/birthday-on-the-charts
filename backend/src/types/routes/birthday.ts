import { Router, Request, Response } from "express";
import { db } from "../db";
import { BirthdayResult } from "../types/music";

const router = Router();

router.get("/", async (req: Request, res: Response) => {
  const { date } = req.query;

  if (!date || typeof date !== "string") {
    return res.status(400).json({ error: "date query param required (YYYY-MM-DD)" });
  }

  const year = new Date(date).getFullYear();

  const [songRows]: any = await db.query(`
    SELECT s.title, a.name AS artist, c.chart_date
    FROM chart_entries c
    JOIN songs s ON c.song_id = s.id
    JOIN artists a ON s.artist_id = a.id
    WHERE c.chart_name = 'Billboard Hot 100'
      AND c.position = 1
      AND c.chart_date <= ?
    ORDER BY c.chart_date DESC
    LIMIT 1
  `, [date]);

  const [yearRows]: any = await db.query(`
    SELECT a.name
    FROM yearly_sales y
    JOIN artists a ON y.artist_id = a.id
    WHERE y.year = ?
    LIMIT 1
  `, [year]);

  const result: BirthdayResult = {
    birthDate: date,
    chartDate: songRows[0].chart_date,
    song: {
      title: songRows[0].title,
      artist: songRows[0].artist
    },
    bestSellingArtist: {
      name: yearRows[0]?.name ?? "Unknown",
      year
    }
  };

  res.json(result);
});

export default router;

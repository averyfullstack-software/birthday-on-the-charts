export interface BirthdayResult {
  birthDate: string;
  chartDate: string;
  song: {
    title: string;
    artist: string;
  };
  bestSellingArtist: {
    name: string;
    year: number;
  };
}

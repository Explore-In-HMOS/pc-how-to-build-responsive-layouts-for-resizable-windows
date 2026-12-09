const AREAS: string[] = ['Hardware', 'Software', 'Access', 'Network'];

export class DeskRecord {
  id: number;
  title: string;
  area: string;
  owner: string;

  constructor(id: number, title: string, area: string, owner: string) {
    this.id = id;
    this.title = title;
    this.area = area;
    this.owner = owner;
  }
}

export function sampleRecords(): DeskRecord[] {
  const owners: string[] = ['Selin', 'Mert', 'Ece', 'Can'];
  const records: DeskRecord[] = [];
  for (let i = 1; i <= 60; i++) {
    records.push(new DeskRecord(i, `${AREAS[i % AREAS.length]} request #${100 + i}`, AREAS[i % AREAS.length],
      owners[i % owners.length]));
  }
  return records;
}

export const FOLDERS: string[] = ['All requests', 'Assigned to me', 'Waiting', 'Closed'];

export enum Breakpoint {
  Compact = 'compact',
  Medium = 'medium',
  Expanded = 'expanded',
  Wide = 'wide'
}

export const MEDIUM_MIN_VP: number = 600;
export const EXPANDED_MIN_VP: number = 1000;
export const WIDE_MIN_VP: number = 1440;

export function breakpointFor(widthVp: number): Breakpoint {
  if (widthVp >= WIDE_MIN_VP) {
    return Breakpoint.Wide;
  }
  if (widthVp >= EXPANDED_MIN_VP) {
    return Breakpoint.Expanded;
  }
  if (widthVp >= MEDIUM_MIN_VP) {
    return Breakpoint.Medium;
  }
  return Breakpoint.Compact;
}

export function paneCount(breakpoint: Breakpoint): number {
  switch (breakpoint) {
    case Breakpoint.Wide:
    case Breakpoint.Expanded:
      return 3;
    case Breakpoint.Medium:
      return 2;
    default:
      return 1;
  }
}

export class ViewportPreset {
  label: string;
  widthVp: number;
  heightVp: number;

  constructor(label: string, widthVp: number, heightVp: number) {
    this.label = label;
    this.widthVp = widthVp;
    this.heightVp = heightVp;
  }
}

export const VIEWPORT_MATRIX: ViewportPreset[] = [
  new ViewportPreset('Snapped 520', 520, 760),
  new ViewportPreset('Half 820', 820, 760),
  new ViewportPreset('Laptop 1200', 1200, 760)
];

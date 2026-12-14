/** Components behind the icon names of the content (see icon-names.ts) */
import {
  Bitcoin,
  BookBookmark,
  FileText,
  GraduationCap,
  Mail,
  University,
} from "@lucide/astro";
import GithubIcon from "./GithubIcon.astro";
import type { IconName } from "./icon-names";
import LinkedinIcon from "./LinkedinIcon.astro";

export const ICONS = {
  Bitcoin,
  BookBookmark,
  FileText,
  Github: GithubIcon,
  GraduationCap,
  Linkedin: LinkedinIcon,
  Mail,
  University,
} satisfies Record<IconName, unknown>;

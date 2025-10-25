import { LinkTo } from '@ember/routing';
import ThemeSwitcher from './theme-switcher';

<template>
  <div class="navbar bg-base-100 shadow-lg">
    <div class="flex-1">
      <LinkTo @route="index" class="btn btn-ghost text-xl">
        Sixeight 🌼
      </LinkTo>
    </div>
    <div class="flex-none">
      <ul class="menu menu-horizontal px-1">
        <li>
          <LinkTo @route="index">Home</LinkTo>
        </li>
      </ul>
      <ThemeSwitcher />
    </div>
  </div>
</template>

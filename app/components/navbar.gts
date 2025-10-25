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
        <li>
          <details>
            <summary>Menu</summary>
            <ul class="bg-base-100 rounded-t-none p-2 z-10">
              <li><a>Link 1</a></li>
              <li><a>Link 2</a></li>
            </ul>
          </details>
        </li>
      </ul>
      <ThemeSwitcher />
    </div>
  </div>
</template>

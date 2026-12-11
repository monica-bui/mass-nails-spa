import assert from "node:assert/strict";
import { test } from "node:test";
import { startApp } from "./test-helpers.ts";

test("the salon offers the four services from its card", async (t) => {
  const { owner } = await startApp(t);
  const response = await owner("GET", "/api/services");
  assert.equal(response.status, 200);
  const active = response.body.services
    .filter((service: { active: number }) => service.active)
    .map(({ name, duration, price }: { name: string; duration: number; price: number }) => [name, duration, price])
    .sort();
  assert.deepEqual(active, [
    ["Classic Manicure", 30, 25],
    ["Dip Powder Manicure", 60, 50],
    ["Gel Manicure", 45, 40],
    ["Spa Pedicure", 45, 45],
  ]);
});

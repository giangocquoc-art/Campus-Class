const CAMPUSCLASS_TABLE_ALIASES: Record<string, string> = {
  profiles: "campusclass_profiles",
  notifications: "campusclass_notifications",
};

type ClientWithFrom = {
  from: (relation: string) => unknown;
};

/**
 * CampusClass shares the SheDo Supabase project. Keep both apps' colliding
 * public table names isolated without changing the rest of the query API.
 */
export function withCampusClassTableAliases<T extends ClientWithFrom>(client: T): T {
  return new Proxy(client, {
    get(target, property) {
      if (property === "from") {
        return (relation: string) =>
          target.from(CAMPUSCLASS_TABLE_ALIASES[relation] ?? relation);
      }

      const value = Reflect.get(target, property, target);
      return typeof value === "function" ? value.bind(target) : value;
    },
  });
}

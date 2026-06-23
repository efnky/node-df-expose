# node-df-expose

Single-stage Dockerfile with an explicit **`EXPOSE 3000`**.

## Expected on deploy
**Port inference → `port=3000` from the Dockerfile `EXPOSE` (highest-priority
signal in the chain).** This is the "safest" case: the port is declared
explicitly, so no compose/.env/regex/AI guessing is needed. App listens on 3000;
should deploy and serve.

> Caveat: 3000 also happens to be the platform's default fallback, so an
> `EXPOSE 3000` alone can't *distinguish* "EXPOSE was honored" from "defaulted
> to 3000". A non-3000 EXPOSE would be a stronger discriminator.

## Run
```bash
npm install
npm start
```

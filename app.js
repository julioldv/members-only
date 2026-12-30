import express from 'express';
import path from 'node:path';

import { indexRouter } from './routes/indexRouter.js';

const app = express();

app.set('views', path.join(import.meta.dirname, 'views'));
app.set('view engine', 'ejs');

app.use(express.static(path.join(import.meta.dirname, 'public')));
app.use(express.urlencoded({ extended: false }));

app.use('/', indexRouter);

//Middlewares
app.use((req, res) => {
    res.status(404).send('Page not found.');
});


//Error middleware
app.use((err, req, res, next) => {
    console.error(err);

    if (res.headersSent) {
        return next(err);
    }

    res.status(500).send('Internal server error.');
});

const PORT = process.env.PORT ?? 3000;

app.listen(PORT, (error) => {
  if (error) {
    throw error;
  }
  console.log(`Listening on port ${PORT}`);
});

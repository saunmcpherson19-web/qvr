import { Router, type IRouter } from "express";
import healthRouter from "./health";
import notifyRouter from "./notify";
import withdrawRouter from "./withdraw";

const router: IRouter = Router();

router.use(healthRouter);
router.use(notifyRouter);
router.use(withdrawRouter);

export default router;

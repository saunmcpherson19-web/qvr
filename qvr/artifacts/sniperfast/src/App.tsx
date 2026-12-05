import { Switch, Route, Router as WouterRouter } from "wouter";
import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import { Toaster } from "@/components/ui/toaster";
import { TooltipProvider } from "@/components/ui/tooltip";
import NotFound from "@/pages/not-found";

const queryClient = new QueryClient();

function Home() {
  return (
    <div className="preview-page">
      <div className="preview-hero">
        <header className="preview-nav">
          <div className="preview-logo">🐱</div>
          <button className="preview-contract">CONTRACT ADDRESS</button>
        </header>
        <main className="preview-stage">
          <div className="preview-partner">StonkFun</div>
          <div className="preview-cat">
            <span className="preview-ear left-ear" />
            <span className="preview-ear right-ear" />
            <span className="preview-face">•ᴗ•</span>
            <span className="preview-hood">HOLD $PURR</span>
          </div>
          <div className="preview-partner"><em>Hyperliquid</em></div>
        </main>
        <h1>First memecoin paired with <span>$HYPE</span></h1>
      </div>
    </div>
  );
}

function Router() {
  return (
    <Switch>
      <Route path="/" component={Home} />
      <Route component={NotFound} />
    </Switch>
  );
}

function App() {
  return (
    <QueryClientProvider client={queryClient}>
      <TooltipProvider>
        <WouterRouter base={import.meta.env.BASE_URL.replace(/\/$/, "")}>
          <Router />
        </WouterRouter>
        <Toaster />
      </TooltipProvider>
    </QueryClientProvider>
  );
}

export default App;

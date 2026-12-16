#include <cassert>
int main() {
    using namespace ht;
    for (const auto easing : {TileEasing::Smooth, TileEasing::Quick, TileEasing::Linear}) {
        assert(TileMotionProgress(-1.0, easing) == 0.0);
        assert(TileMotionProgress(1.5, easing) == 1.0);
        double prev = 0.0;
        for (int i = 0; i <= 100; ++i) {
            double next = TileMotionProgress(i / 100.0, easing);
            assert(next >= prev && next <= 1.0);
            prev = next;
        }
    }
    const RECT from{-1920,-20,-1000,680}, to{-950,10,-10,590};
    const RECT a = TileMotionFrame(from,to,0.0), b = TileMotionFrame(from,to,1.0);
    assert(EqualRect(&a,&from) && EqualRect(&b,&to));
    for (const RECT area : {RECT{-1920,0,0,1080}, RECT{0,-1920,1080,0}, RECT{0,0,1365,767}}) {
        LayoutParams p{};
        p.kind = LayoutKind::Grid;
        p.innerGap = 9;
        for (int n=1; n<=20; ++n) {
            const auto tiles = ComputeLayout(area,n,p);
            assert(tiles.size() == static_cast<size_t>(n));
            for (size_t i=0; i<tiles.size(); ++i) {
                const auto& t=tiles[i];
                assert(t.left>=area.left && t.top>=area.top && t.right<=area.right && t.bottom<=area.bottom);
                assert(!IsRectEmpty(&t));
                for (size_t j=0; j<i; ++j) {
                    RECT overlap{};
                    assert(!IntersectRect(&overlap,&t,&tiles[j]));
                }
            }
        }
        auto rejected = area;
        assert(!ApplyResize(area,3,p,0,rejected));
    }
    LayoutKind grid{};
    assert(ParseLayoutName(L"GRID",&grid) && grid == LayoutKind::Grid);
    Command cmd{};
    assert(ParseCommand(L"workspace last",&cmd) && cmd.kind == CommandKind::WorkspaceLast);
    assert(!ParseCommand(L"workspace last extra",&cmd));
    WindowFacts facts{};
    facts.processName=L"antigravity.exe";
    facts.title=L"A - Picture-in-Picture";
    MatchRule rule{};
    assert(ParseRule(L"process:Antigravity.exe",&rule) && RuleMatches(rule,facts));
    assert(ParseRule(L"processglob:ANT?gr*vity.exe",&rule) && RuleMatches(rule,facts));
    assert(ParseRule(L"processglob:ant.exe*",&rule) && !RuleMatches(rule,facts));
    assert(ParseRule(L"titleglob:*picture-in-picture*",&rule) && RuleMatches(rule,facts));
    facts.processName.clear();
    assert(ParseRule(L"processglob:*",&rule) && !RuleMatches(rule,facts));
    std::puts("Passed: easing, placement, 60 grid cases, workspace-last command, app rule matching.");
}

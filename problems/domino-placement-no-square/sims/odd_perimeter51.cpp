// Exact finite-state search for the previous-turn-only perimeter variant.
// Usage: odd_perimeter51 H W
// Forcing alternatives are generated on the whole lattice; recursion retains
// only moves whose two new cells lie in the proposed bounding rectangle.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <tuple>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask = unsigned __int128;

struct Cell {
  int r, c;
  bool operator<(const Cell& z) const { return tie(r,c) < tie(z.r,z.c); }
  bool operator==(const Cell& z) const { return r==z.r && c==z.c; }
};
struct StateKey {
  Mask occupied;
  int highlight;
  bool old_horizontal;
  int nmem, r0, c0, r1, c1;
  bool operator==(const StateKey& z) const {
    return occupied==z.occupied && highlight==z.highlight &&
      old_horizontal==z.old_horizontal && nmem==z.nmem &&
      r0==z.r0 && c0==z.c0 && r1==z.r1 && c1==z.c1;
  }
};
struct KeyHash {
  size_t operator()(const StateKey& k) const {
    uint64_t lo=(uint64_t)k.occupied, hi=(uint64_t)(k.occupied>>64);
    size_t h=k.highlight*131+k.old_horizontal+k.nmem*31+
      k.r0*17+k.c0*19+k.r1*23+k.c1*29;
    h ^= hash<uint64_t>{}(lo)+0x9e3779b9+(h<<6)+(h>>2);
    h ^= hash<uint64_t>{}(hi)+0x9e3779b9+(h<<6)+(h>>2);
    return h;
  }
};

static int H,W;
static vector<Cell> cells;
static vector<int> perimeter;
static unordered_set<StateKey,KeyHash> failed;
static uint64_t visited_states=0;

static bool inside(Cell p) { return 0<=p.r && p.r<H && 0<=p.c && p.c<W; }
static int index_of(Cell p) { return p.r*W+p.c; }
static Mask bit(int i) { return (Mask)1<<i; }
static const Cell sentinel{-100000,-100000};
static vector<Cell> neighbors(Cell p) {
  return {{p.r+1,p.c},{p.r-1,p.c},{p.r,p.c+1},{p.r,p.c-1}};
}
static bool occupied(Mask s, Cell p, Cell x=sentinel, Cell y=sentinel) {
  if (p==x || p==y) return true;
  return inside(p) && ((s>>index_of(p))&1);
}
static bool filled_new(Mask s, int r, int c, Cell x, Cell y) {
  return occupied(s,{r,c},x,y) && occupied(s,{r+1,c},x,y) &&
    occupied(s,{r,c+1},x,y) && occupied(s,{r+1,c+1},x,y);
}
static bool filled_old(Mask s, int r, int c) {
  return occupied(s,{r,c}) && occupied(s,{r+1,c}) &&
    occupied(s,{r,c+1}) && occupied(s,{r+1,c+1});
}
static vector<Cell> new_blocks(Mask s, Cell x, Cell y) {
  set<Cell> candidates;
  for (Cell z : {x,y}) {
    candidates.insert({z.r,z.c}); candidates.insert({z.r-1,z.c});
    candidates.insert({z.r,z.c-1}); candidates.insert({z.r-1,z.c-1});
  }
  vector<Cell> out;
  for (Cell p : candidates)
    if (filled_new(s,p.r,p.c,x,y) && !filled_old(s,p.r,p.c)) out.push_back(p);
  // Two adjacent cells can create at most the two squares sharing their edge.
  if (out.size()>2) abort();
  return out;
}
static bool aligned(const vector<Cell>& previous, const vector<Cell>& current) {
  if (current.empty() || previous.empty()) return true;
  for (Cell p : current) {
    bool witness=false;
    for (Cell q : previous)
      if (p.r!=q.r && p.c!=q.c) { witness=true; break; }
    if (!witness) return false;
  }
  return true;
}
struct Move { Cell x,y; vector<Cell> completed; };
static vector<Move> basic_legal_moves(Mask s, Cell h, bool old_horizontal,
                                      const vector<Cell>& previous) {
  vector<Move> completing, quiet;
  for (Cell x : neighbors(h)) {
    if (occupied(s,x)) continue;
    for (Cell y : neighbors(x)) {
      if (occupied(s,y,x)) continue;
      vector<Cell> C=new_blocks(s,x,y);
      if (!aligned(previous,C)) continue;
      bool horizontal=(x.r==y.r);
      if (!C.empty()) completing.push_back({x,y,C});
      else if (horizontal!=old_horizontal) quiet.push_back({x,y,C});
    }
  }
  // Global forcing: if any basic completing move exists anywhere, quiet moves vanish.
  return completing.empty() ? quiet : completing;
}
static StateKey make_key(Mask s, int h, bool horizontal, vector<Cell> P) {
  sort(P.begin(),P.end());
  if (P.size()>2) abort();
  StateKey k{}; k.occupied=s; k.highlight=h; k.old_horizontal=horizontal;
  k.nmem=(int)P.size();
  if (k.nmem>0) { k.r0=P[0].r; k.c0=P[0].c; }
  if (k.nmem>1) { k.r1=P[1].r; k.c1=P[1].c; }
  return k;
}
static bool search(Mask s, int h, bool old_horizontal, vector<Cell> previous) {
  ++visited_states;
  for (int i : perimeter) if (!((s>>i)&1)) goto not_full;
  return true;
not_full:
  StateKey key=make_key(s,h,old_horizontal,previous);
  if (failed.count(key)) return false;
  for (const Move& m : basic_legal_moves(s,cells[h],old_horizontal,previous)) {
    if (!inside(m.x) || !inside(m.y)) continue;
    Mask next=s|bit(index_of(m.x))|bit(index_of(m.y));
    if (search(next,index_of(m.y),m.x.r==m.y.r,m.completed)) return true;
  }
  failed.insert(key);
  return false;
}

int main(int argc,char**argv) {
  if (argc!=3) { cerr << "usage: odd_perimeter51 H W\n"; return 2; }
  H=atoi(argv[1]); W=atoi(argv[2]);
  if (H<2 || W<2 || H*W>128) {
    cerr << "require 2<=H,W and H*W<=128\n"; return 2;
  }
  cells.resize(H*W);
  for (int r=0;r<H;r++) for (int c=0;c<W;c++) cells[r*W+c]={r,c};
  for (int r=0;r<H;r++) for (int c=0;c<W;c++)
    if (r==0 || r==H-1 || c==0 || c==W-1) perimeter.push_back(r*W+c);
  bool found=false;
  for (int i=0;i<H*W && !found;i++) for (Cell y:neighbors(cells[i])) {
    if (!inside(y)) continue;
    if (search(bit(i)|bit(index_of(y)),index_of(y),cells[i].r==y.r,{})) {
      found=true; break;
    }
  }
  cout << H << "x" << W << " nodes=" << visited_states
       << " failed_states=" << failed.size()
       << " perimeter_play=" << (found?"FOUND":"none") << "\n";
  return 0;
}

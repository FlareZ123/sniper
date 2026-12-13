#!/usr/bin/env python3
from pathlib import Path
s=Path('direct_witness_csp38_v5.cpp').read_text()
s=s.replace('struct Cand{int i;M mask,demand;int fex,lcount;};','struct Cand{int i;M mask,demand;int fex,lcount;bool dirty,self;int owner,weight;M forcedGood;};')
s=s.replace('vector<vector<int>> patterns;','vector<array<int,9>> patterns;')
s=s.replace('vector<int> ass,answer;','vector<int> ass,answer;vector<array<int,9>> flows;vector<M> pairX,badPossible;')
s=s.replace('tightMasks.resize(X.size());centerMasks.resize(X.size());','tightMasks.resize(X.size());centerMasks.resize(X.size());pairX.resize(k);badPossible.resize(k*n);for(auto f:p.patterns){if(f[0]+f[3]+f[6]==b&&f[2]+f[5]+f[8]==qY)flows.push_back(f);}')
s=s.replace('v|=X[j];}if(pc(v)>cap)', 'v|=X[j];for(M row:XR)if(pc(row&v)>=2&&pc(row&X[j])<2)return false;}if(pc(v)>cap)')
s=s.replace('bool lineAdd(vector<Forced>&ls,const Opt&o,const vector<int>&as){\n  M v=o.line,f=o.forbid;int c=1<<o.i,m=o.matching?c:0;', '''bool forceLine(vector<Forced>&ls,M v,M f,int c,int m,const vector<int>&as){
  if(!close(v)||(v&f))return false;''')
s=s.replace('pc(v&ls[j].mask)>=2||mustMerge(m,ls[j].matching,as)', 'pc(v&ls[j].mask)>=2||(c&ls[j].centers)||mustMerge(m,ls[j].matching,as)')
s=s.replace('ls.push_back({v,f,c,m});return true;\n }','''ls.push_back({v,f,c,m});return true;
 }
 bool lineAdd(vector<Forced>&ls,const Opt&o,const vector<int>&as){int c=1<<o.i;return forceLine(ls,o.line,o.forbid,c,o.matching?c:0,as);}
 // Forward-good-arc necessities: all good external arcs have dirty heads;
 // self-free sources are all-free and all their free-label targets are clean.
 bool directedCompatible(const Cand&a,const Cand&b) const {
  if(a.self&&(b.mask&XR[a.i])&&((b.demand&XR[a.i])||b.dirty))return false;
  if(!a.dirty&&(!b.dirty||a.owner==b.i)&&(a.forcedGood&b.demand))return false;
  return true;
 }
 bool pairCompatible(int ca,int cb) const {
  const Cand&a=C[ca],&b=C[cb];if(a.i==b.i)return ca==cb;
  return !(a.mask&b.mask)&&directedCompatible(a,b)&&directedCompatible(b,a);
 }
 // Bad-required arcs from a clean source have distinct intersection points.
 // Two such obligations would force its free donor's pair-line to equal H_i.
 bool badRequirements(int ca,const vector<int>&as) const {
  const Cand&a=C[ca];if(a.dirty)return true;M z=0;
  for(int cb:as)if(cb>=0&&C[cb].i!=a.i){const Cand&b=C[cb];if(!b.dirty||a.owner==b.i)z|=b.demand&pairX[a.i];}
  return pc(z)<=1;
 }
 bool allBadRequirements(const vector<int>&as) const {for(int ci:as)if(ci>=0&&!badRequirements(ci,as))return false;return true;}
 bool lineCompatible(M v,const vector<int>&as) const {
  for(int ci:as)if(ci>=0){const Cand&c=C[ci];if((v&c.mask)==c.mask)return false;
   int paired=0;for(M z=(c.dirty?c.mask:c.demand)&v;z;z&=z-1){int p=low(z);paired+=(pc(v&XR[p/3])>=2);}if(paired>=2)return false;
  }return true;
 }
 // A good external arc i->j forces reverse witness K_i through D_i and
 // the other two labels of Y_j. This uses the analytic dirty-head splice.
 bool forceArcLines(vector<Forced>&ls,const vector<int>&as){
  for(int ci:as)if(ci>=0){const Cand&a=C[ci];if(a.dirty||a.self)continue;M required=0;int heads[2]={-1,-1};M pair=pairX[a.i];
   int h=0;for(M z=pair;z;z&=z-1,h++){M p=bit(low(z));for(int cb:as)if(cb>=0&&C[cb].i!=a.i&&(C[cb].demand&p)){heads[h]=cb;if(!C[cb].dirty||a.owner==C[cb].i)required|=p;break;}}
   if(pc(required)>1)return false;
   M fr=a.mask^a.demand;M rem=XR[a.owner]^fr;
   h=0;for(M z=pair;z;z&=z-1,h++)if(heads[h]>=0){M p=bit(low(z)),inter=pair^p;const Cand&b=C[heads[h]];
    if(required&p){if(!forceLine(ls,rem|inter,fr,0,0,as))return false;}
    else if((a.forcedGood&p)||required){if(!b.dirty)return false;M line=a.demand|(b.mask^p);if(!forceLine(ls,line,pairX[a.i],1<<a.i,0,as))return false;}
   }
  }
  for(auto l:ls)if(!lineCompatible(l.mask,as))return false;return true;
 }
 // Exact occupancy Hall test for a 3-column capacity vector, on each source class.
 bool flowFeasible(const vector<vector<int>>&active){
  if(flows.empty())return false;
  int cnt[3][8]={};for(int i=0;i<k;i++){int allow=0;for(int ci:active[i])allow|=1<<C[ci].lcount;cnt[pc(XR[i]&L)][allow]++;}
  for(auto f:flows){bool good=true;for(int x=0;x<3&&good;x++)for(int S=1;S<8;S++){int req=0,cap=0;for(int q=1;q<8;q++)if((q&S)==q)req+=cnt[x][q];for(int y=0;y<3;y++)if(S>>y&1)cap+=f[3*x+y];if(req>cap){good=false;break;}}if(good)return true;}return false;
 }
 bool weightFeasible(const vector<vector<int>>&active){int n=0;for(auto&v:active){int mx=-100;for(int ci:v)mx=max(mx,C[ci].weight);n+=mx;}return n>=k;}
''')
s=s.replace('bool build(){C.clear();for(auto&v:dom)v.clear();for(auto&v:loc)v.clear();for(int i=0;i<k;i++){','''bool build(){C.clear();for(auto&v:dom)v.clear();for(auto&v:loc)v.clear();
  for(int i=0;i<k;i++){pairX[i]=XR[i]&X[center[i]];for(int f=0;f<n;f++){M possible=0;for(M z=pairX[i];z;z&=z-1){M p=bit(low(z)),v=(XR[f/3]^bit(f))|(pairX[i]^p);if(close(v))possible|=p;}badPossible[i*n+f]=possible;}}
  for(int i=0;i<k;i++){''')
s=s.replace('int ci=C.size();C.push_back({i,Ti,dp,fe,lc});','''int owner=low(bit(low(ff)))/3;bool self=owner==i,dirty=!self&&bool(pool[center[i]]&bit(low(ff)));int internal=0;for(M z=dp;z;z&=z-1)internal+=(center[low(z)/3]==center[i]);
     M fg=dirty?0:(self?pairX[i]:(pairX[i]&~badPossible[i*n+low(ff)]));
     int wt=dirty?3:internal-(self?1:0);
     int ci=C.size();C.push_back({i,Ti,dp,fe,lc,dirty,self,owner,wt,fg});''')
s=s.replace('for(auto l:ls)if((c.mask&l.mask)==c.mask)return false;return true;}', '''for(auto l:ls)if((c.mask&l.mask)==c.mask)return false;
  for(int cj:as)if(cj>=0&&!pairCompatible(ci,cj))return false;
  if(!badRequirements(ci,as))return false;
  return true;}''')
s=s.replace('for(auto l:nl)for(int ci:next)if(ci>=0&&((C[ci].mask&l.mask)==C[ci].mask))return false;\n  return true;', '''if(!allBadRequirements(next)||!forceArcLines(nl,next))return false;
  return true;''')
# Before expensive reverse enumeration, check global necessary weighted count and flow Hall.
s=s.replace('  // Look first at those with already assigned rows or fewest candidate combinations.','''  if(!weightFeasible(active)||!flowFeasible(active))return false;
  // Necessary pair support for any marked label whose owner is a different index.
  // This is a safe relaxation: the true candidate of that owner must coexist.
  bool changed=false;for(int i=0;i<k;i++)if(as[i]<0){auto&v=active[i];auto end=remove_if(v.begin(),v.end(),[&](int ci){const Cand&c=C[ci];for(M z=c.mask;z;z&=z-1){int j=low(z)/3;if(i==j)continue;bool ok=false;for(int cj:active[j])if(pairCompatible(ci,cj)){ok=true;break;}if(!ok)return true;}return false;});if(end!=v.end()){changed=true;v.erase(end,v.end());}if(v.empty())return false;}
  if(changed){for(auto&v:aloc)v.clear();for(auto&v:active)for(int ci:v)for(M z=C[ci].mask;z;z&=z-1)aloc[low(z)].push_back(ci);if(!weightFeasible(active)||!flowFeasible(active))return false;}
  // Look first at those with already assigned rows or fewest candidate combinations.''')
s=s.replace('if(common||pair!=c.demand||rev!=srcpair)forbid|=srcout;','if(common||(!c.dirty&&pair!=c.demand)||rev!=srcpair)forbid|=srcout;')
s=s.replace('p.patterns.assign(p.np,vector<int>(p.b));','p.patterns.resize(p.np);')
s=s.replace('for(auto&q:P)if(q.b>=bmin&&q.b<=d-k+p.D&&p.b<=d-k+q.D)revMax[q.b]=max(revMax[q.b],q.D);','for(auto&q:P)if(q.b>=bmin&&q.b<=d-k+p.D&&p.b<=d-k+q.D)revMax[q.b]=max(revMax[q.b],q.D);')
# At full assignment flow must be checked too (all chosen rows single domains), count too.
s=s.replace('if(bt<tmin||bt>tmax)return false;answer=as;return true;','if(bt<tmin||bt>tmax)return false;vector<vector<int>> full(k);for(int i=0;i<k;i++)full[i]={as[i]};if(!flowFeasible(full)||!weightFeasible(full))return false;answer=as;return true;')
Path('direct_witness_csp38_v6.cpp').write_text(s)

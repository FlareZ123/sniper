#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
constexpr int K=3, R=9, Z=1<<R, FULL=Z-1, INF=100, NINF=-100;
using Perm=array<int,K>;
using Lift=array<int,6>;
vector<Perm> perms;
int comp[6][6], invp[6], pc[Z];
int expa[8], sheetmask[3];
int encode(Lift x){int k=0;for(int a:x)k=k*6+a;return k;}
Lift decode(int k){Lift x;for(int j=5;j>=0;--j){x[j]=k%6;k/=6;}return x;}
int permid(Perm p){return find(perms.begin(),perms.end(),p)-perms.begin();}
void init(){Perm p={0,1,2};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));
 for(int a=0;a<6;a++)for(int b=0;b<6;b++){Perm q;for(int i=0;i<3;i++)q[i]=perms[a][perms[b][i]];comp[a][b]=permid(q);if(comp[a][b]==0)invp[a]=b;}
 for(int i=0;i<Z;i++)pc[i]=popcount((unsigned)i);
 for(int s=0;s<3;s++)sheetmask[s]=7<<(3*s);
 for(int a=0;a<8;a++)for(int s=0;s<3;s++)if(a>>s&1)expa[a]|=sheetmask[s];
}
array<int,3> triple(Lift L,int h){return {0,L[2*h],L[2*h+1]};}
// simultaneous sheet conjugation, rail permutation (and renormalization on rail 0), far-hub swap
Lift transform(Lift L,int sig,int rail,bool sw){Lift Y;for(int h=0;h<3;h++){
 int oldh=h==0?0:sw?3-h:h;auto P=triple(L,oldh);int g=invp[P[perms[rail][0]]];
 for(int i=1;i<3;i++)Y[2*h+i-1]=comp[sig][comp[g][comp[P[perms[rail][i]]][invp[sig]]]];
 }return Y;}
bool connected(Lift L){int seen=1;for(int j=0;j<3;j++)for(int s=0;s<3;s++)if(seen>>s&1)for(int a:L)seen|=1<<perms[a][s];return seen==7;}
vector<pair<int,int>> reps(){vector<char> seen(46656);vector<pair<int,int>> out;for(int x=0;x<46656;x++)if(!seen[x]){Lift L=decode(x);set<int> orbit;for(int s=0;s<6;s++)for(int r=0;r<6;r++)for(int t=0;t<2;t++)orbit.insert(encode(transform(L,s,r,t)));for(int y:orbit)seen[y]=1;if(connected(L))out.push_back({x,(int)orbit.size()});}return out;}
// Rail index 3*s+i. Hub mask expansion and inverse neighborhoods.
struct Hub {int mask[3]={};int expand[8]={};int okC[Z]={};int okD[Z]={};int needD[Z]={};};
Hub hub(array<int,3> p){Hub h;for(int s=0;s<3;s++)for(int i=0;i<3;i++)h.mask[perms[p[i]][s]]|=1<<(3*s+i);
 for(int a=0;a<8;a++)for(int j=0;j<3;j++)if(a>>j&1)h.expand[a]|=h.mask[j];
 for(int x=0;x<Z;x++)for(int j=0;j<3;j++){int t=pc[x&h.mask[j]];if(t==2)h.okC[x]|=1<<j;if(t>=2)h.okD[x]|=1<<j;if(t==0)h.needD[x]|=1<<j;}
 return h;}
struct Far {array<int8_t,Z*Z> C,D;};
Far far_table(const Hub &c,const Hub &d){Far t;t.C.fill(NINF);t.D.fill(INF);
 for(int r=0;r<Z;r++){
  // C: c,d selected only when exactly two neighboring r bits.
  for(int cm=c.okC[r];;cm=(cm-1)&c.okC[r]){int ce=c.expand[cm];for(int dm=d.okC[r];;dm=(dm-1)&d.okC[r]){int de=d.expand[dm];
   if(!(r&~(ce|de))){int qreq=r&~(ce&de);int free=FULL^r;int val=pc[r]+pc[cm]+pc[dm];
    for(int qf=free;;qf=(qf-1)&free){int q=qreq|qf;auto &v=t.C[q*Z+(r&q)];v=max((int)v,val);if(!qf)break;}}
   if(!dm)break;}if(!cm)break;}
  // D: every c,d has one selected r, selected c,d have at least two.
  if(c.needD[r]||d.needD[r])continue;
  for(int cm=c.okD[r];;cm=(cm-1)&c.okD[r]){int ce=c.expand[cm];for(int dm=d.okD[r];;dm=(dm-1)&d.okD[r]){int de=d.expand[dm];
   if(!(r&~(ce|de))){int qreq=(FULL^(ce|de))|(r&~(ce&de));int free=FULL^qreq;int val=pc[r]+pc[cm]+pc[dm];
    for(int qf=free;;qf=(qf-1)&free){int q=qreq|qf;auto &v=t.D[q*Z+r];v=min((int)v,val);if(!qf)break;}}
   if(!dm)break;}if(!cm)break;}
 }
 // D[q][need] = min over r superset need.
 for(int q=0;q<Z;q++)for(int bit=0;bit<R;bit++)for(int m=0;m<Z;m++)if(!(m>>bit&1))t.D[q*Z+m]=min(t.D[q*Z+m],t.D[q*Z+(m|(1<<bit))]);
 return t;
}
struct Tables {array<int,Z> Cstrict,Cperm;array<int8_t,Z*Z> C,D;};
Tables tables(const Hub &b,const Far &f){Tables t;t.Cstrict.fill(NINF);t.Cperm.fill(NINF);t.D.fill(INF);t.C.fill(NINF);
 // C: enumerate q, selected middle b, selected near a, admissible p.
 for(int q=0;q<Z;q++)for(int bm=b.okC[q];;bm=(bm-1)&b.okC[q]){int be=b.expand[bm];int forced=q&~be;
  for(int am=0;am<8;am++){
   int ae=expa[am];int allowed=q|ae;int free=allowed^forced;
   for(int sub=free;;sub=(sub-1)&free){int p=forced|sub;
    bool ok=true;for(int s=0;s<3;s++)if(am>>s&1 && pc[p&sheetmask[s]]!=2){ok=false;break;}
    if(ok){int e=p&~(q&ae);int need=q&~(p&be);int far=f.C[q*Z+need];if(far>=0){int val=pc[p]+pc[q]+pc[am]+pc[bm]+far;t.Cperm[e]=max(t.Cperm[e],val);t.C[e*Z+p]=max((int)t.C[e*Z+p],val);if(e==p)t.Cstrict[e]=max(t.Cstrict[e],val);}}
    if(!sub)break;}
  }if(!bm)break;}
 // D: only boundary masks with 1 or 2 selected ports at each sheet.
 for(int p=0;p<Z;p++){
  bool ok=true;int aok=0;for(int s=0;s<3;s++){int k=pc[p&sheetmask[s]];if(k<1||k>2){ok=false;break;}if(k==2)aok|=1<<s;}
  if(!ok)continue;
  for(int am=aok;;am=(am-1)&aok){int ae=expa[am];
   for(int q=0;q<Z;q++)if(!b.needD[q]){
    // ext p deficit >1 iff selected p has no selected internal neighbor.
    if(p&~(q|ae))continue;
    int ereq=(FULL^(q|ae)) | (p&~(q&ae));
    for(int bm=b.okD[q];;bm=(bm-1)&b.okD[q]){int be=b.expand[bm];
     if(!(q&~(p|be))){int need=(FULL^(p|be))|(q&~(p&be));int far=f.D[q*Z+need];if(far<INF){int val=pc[p]+pc[q]+pc[am]+pc[bm]+far;auto &v=t.D[p*Z+ereq];v=min((int)v,val);}}
     if(!bm)break;}
   }if(!am)break;}
  // min over required exterior masks contained in actual E.
  for(int bit=0;bit<R;bit++)for(int e=0;e<Z;e++)if(e>>bit&1)t.D[p*Z+e]=min(t.D[p*Z+e],t.D[p*Z+(e^(1<<bit))]);
 }
 return t;
}
// D bound max(B+2W)/60, local relative colorings arbitrary. All six global
// labelings, six nonconstant and two uniform sheet mixed orientations.
vector<pair<int,int>> dom_sums(const Tables&t){vector<pair<int,int>> out;for(int p1=0;p1<6;p1++)for(int p2=0;p2<6;p2++){
 int bal=0,all=0;for(int g=0;g<6;g++){int a[3],m[3];int loc[]={0,p1,p2};for(int s=0;s<3;s++){
 a[s]=1<<(3*s+perms[loc[s]][perms[g][0]]);m[s]=1<<(3*s+perms[loc[s]][perms[g][1]]);}
 for(int mask=0;mask<8;mask++){int P=0,E=0;for(int s=0;s<3;s++){P|=a[s];E|=a[s];if(mask>>s&1)P|=m[s];else E|=m[s];}int d=t.D[P*Z+E];assert(d<INF);if(mask==0||mask==7)all+=d;else bal+=d;}
 }out.emplace_back(bal,all);}return out;}
// U_t = sum over all q (4 active ports), O (t outward among remaining 5)
// of the best C(P,q) for q subset P subset q union O.
array<int,6> cycle_sums(const Tables&t){array<int,6> U={};for(int q=0;q<Z;q++)if(pc[q]==4){int free=FULL^q;
 for(int o=free;;o=(o-1)&free){int best=NINF;for(int sub=o;;sub=(sub-1)&o){best=max(best,(int)t.C[q*Z+(q|sub)]);if(!sub)break;}assert(best>=0);U[pc[o]]+=best;if(!o)break;}}
 return U;}
// A cyclic shore contained in tile, <=3 internal+port boundary. All connected
// shores occur as components after deleting their internal boundary edges.
// A cyclic disconnected shore has a cyclic connected component of no larger boundary.
bool eligible(Lift L){constexpr int V=39;vector<pair<int,int>> ed;int p0=0,q0=9,r0=18,a0=27,b0=30,c0=33,d0=36;
 for(int s=0;s<3;s++)for(int i=0;i<3;i++){int j=3*s+i;ed.push_back({p0+j,q0+j});ed.push_back({q0+j,r0+j});ed.push_back({p0+j,a0+s});ed.push_back({q0+j,b0+perms[triple(L,0)[i]][s]});ed.push_back({r0+j,c0+perms[triple(L,1)[i]][s]});ed.push_back({r0+j,d0+perms[triple(L,2)[i]][s]});}
 // use bit masks and enumerate cut deletions size <=3.
 uint64_t nb[V]={};for(auto[u,v]:ed){nb[u]|=1ULL<<v;nb[v]|=1ULL<<u;}
 const uint64_t ALL=(1ULL<<V)-1;
 auto test=[&](){uint64_t left=ALL;while(left){uint64_t S=0,t=left&-left;while(t){int v=countr_zero(t);uint64_t bit=1ULL<<v;t^=bit;S|=bit;t|=nb[v]&~S;}left&=~S;if(S==ALL)return true;
   // count original internal edges within S and ports; cubic total boundary=3|S|-2e.
   int edges=0;for(auto[u,v]:ed)if((S>>u&1)&&(S>>v&1))edges++;
   int sz=popcount(S);if(edges>=sz && 3*sz-2*edges<=3)return false;
  }return true;};
 auto flip=[&](int i){auto[u,v]=ed[i];nb[u]^=1ULL<<v;nb[v]^=1ULL<<u;};
 if(!test())return false;for(int i=0;i<(int)ed.size();i++){flip(i);if(!test())return false;for(int j=i+1;j<(int)ed.size();j++){flip(j);if(!test())return false;for(int k=j+1;k<(int)ed.size();k++){flip(k);if(!test())return false;flip(k);}flip(j);}flip(i);}return true;
}
// Independent bipartition-mask oracle; fixed boundary (P,E). It does not
// split into layers or use the far/near dynamic programming recurrence.
struct Side {
 int A[21]={},B[18]={};
 Side(Lift L){auto add=[&](int a,int b){A[a]|=1<<b;B[b]|=1<<a;};
  for(int s=0;s<3;s++)for(int i=0;i<3;i++){int j=3*s+i;add(j,j);add(j,9+s);add(9+j,j);add(18+perms[triple(L,0)[i]][s],j);add(9+j,12+perms[triple(L,1)[i]][s]);add(9+j,15+perms[triple(L,2)[i]][s]);}}
 int opt(int P,int E,bool dom)const{
  int best=dom?INF:NINF;
  for(int tail=0;tail<(1<<12);tail++){int a=P|(tail<<9);int bmask=0;bool ok=true;
   for(int i=0;i<18;i++){int k=popcount((unsigned)(B[i]&a));if(dom&&k==0){ok=false;break;}if(dom?k>=2:k==2)bmask|=1<<i;}
   if(!ok)continue;int wa=popcount((unsigned)a);
   for(int b=bmask;;b=(b-1)&bmask){int val=wa+popcount((unsigned)b);
    if(dom?val<best:val>best){bool yes=true;
     for(int i=0;i<21;i++)if(dom||(a>>i&1)){int k=popcount((unsigned)(A[i]&b))+(i<9&&(E>>i&1));if(dom?k<1+(a>>i&1):k!=2){yes=false;break;}}
     if(yes)best=val;
    }if(!b)break;
   }
  }return best;
 }
};
uint32_t rng=0x9e3779b9;uint32_t rnd(){rng^=rng<<13;rng^=rng>>17;rng^=rng<<5;return rng;}
void direct_checks(const vector<pair<int,int>>& Rv){long long cchecks=0,dchecks=0;for(int rep=0;rep<32;rep++){
 int x=rep==0?22:Rv[rnd()%Rv.size()].first;Lift L=decode(x);auto T=tables(hub(triple(L,0)),far_table(hub(triple(L,1)),hub(triple(L,2))));Side S(L);
 for(int z=0;z<12;z++){int P=rnd()%Z,E=(rnd()%Z)&P;int C=S.opt(P,E,false);assert(C==T.C[E*Z+P]);cchecks++;}
 for(int z=0;z<12;z++){int P=0,E=0;for(int s=0;s<3;s++){int a=rnd()%3,m=(a+1+rnd()%2)%3;P|=1<<(3*s+a);E|=1<<(3*s+a);if(rnd()&1)P|=1<<(3*s+m);else E|=1<<(3*s+m);}int D=S.opt(P,E,true);assert(D==T.D[P*Z+E]);dchecks++;}
 }
 fprintf(stderr,"Independent direct enumeration passed %lld C and %lld D fixed-boundary comparisons.\n",cchecks,dchecks);
}
int main(int argc,char**argv){init();auto Rv=reps();int total=0;for(auto[x,o]:Rv)total+=o;assert(Rv.size()==766&&total==46466);
 if(argc>1&&string(argv[1])=="direct"){direct_checks(Rv);return 0;}
 int eligible_reps=0,eligible_normalized=0,forbidden_reps=0,forbidden_normalized=0,minmargin=INF*1000,worst=-1,wu=0,wv=0;long long Cstates=0,Dstates=0;
 for(auto [x,o]:Rv){Lift L=decode(x);if(!eligible(L)){forbidden_reps++;forbidden_normalized+=o;continue;}eligible_reps++;eligible_normalized+=o;
  auto T=tables(hub(triple(L,0)),far_table(hub(triple(L,1)),hub(triple(L,2))));auto vs=dom_sums(T);auto us=cycle_sums(T);int U=us[2]+us[3],V=0;for(auto[v,w]:vs)V=max(V,v+2*w);int margin=U-42*V;assert(margin>=2196);if(margin<minmargin){minmargin=margin;worst=x;wu=U;wv=V;}Cstates+=2520;Dstates+=36*48;
 }
 assert(eligible_reps==538&&eligible_normalized==33696&&forbidden_reps==228&&forbidden_normalized==12770&&minmargin==2196);
 printf("connected symmetry representatives=%zu normalized=%d\neligible representatives=%d normalized=%d\nforbidden representatives=%d normalized=%d\n",Rv.size(),total,eligible_reps,eligible_normalized,forbidden_reps,forbidden_normalized);
 printf("minimum U-42V=%d at representative %d (U=%d,V=%d)\nC averaging entries=%lld D averaging entries=%lld\n",minmargin,worst,wu,wv,Cstates,Dstates);
 printf("PASS: margin >= 2196/2520 = 61/70 per 3-lift tile.\n");
 if(argc>1&&string(argv[1])=="full"){direct_checks(Rv);}
}

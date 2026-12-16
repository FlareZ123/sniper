// Exact ordinary-degree finite prime cyclic Goh ratio search.
// C++17, q <= 63. Independent direct small-color / sumset-closure algorithm.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <tuple>
#include <unordered_set>
#include <vector>
using U=uint64_t; using I=int64_t;
int q,num,den; U FULL; int inv[64],r[64];
int pc(U x){return __builtin_popcountll(x);} int low(U x){return __builtin_ctzll(x);} U bit(int i){return U(1)<<i;}
int mod(int x){x%=q;return x<0?x+q:x;}
U rot(U x,int d){d=mod(d);return d?((x<<d)|(x>>(q-d)))&FULL:x;}
U sumset(U A,U B){U S=0;for(U v=B;v;v&=v-1)S|=rot(A,low(v));return S;}
void printSet(U A){std::cout<<'{';bool first=true;for(U v=A;v;v&=v-1){if(!first)std::cout<<',';first=false;std::cout<<low(v);}std::cout<<'}';}
int mindegree(U C,U S){int d=q;for(U v=C;v;v&=v-1){int x=low(v);d=std::min(d,pc(rot(C^bit(x),x)&(FULL^S)));}return C?d:0;}
bool degrees(U C,U S,int g){for(U v=C;v;v&=v-1){int x=low(v);if(pc(rot(C^bit(x),x)&S)>g)return false;}return true;}
bool prime(int x){if(x<2)return false;for(int d=2;d*d<=x;++d)if(x%d==0)return false;return true;}
struct Row{int b,c,d,s;};
// All necessary conditions are stated in the accompanying proof: Cauchy--Davenport,
// overlap injection, pairwise good-neighborhood intersections, and Pollard.
bool scalar(int b,int c,int d,int s){
 int u=q-s;
 if(b+c>q||d<1||d>=c||s<2*b+c-1||s>=q||d>u)return false;
 if(I(den)*b*d<I(num)*s)return false;
 if(s<3*b+c-2&&d>s-b-c)return false;
 if(I(std::min(q,2*c-1)-1)*std::max(0,2*d-u)>I(c)*(c-1))return false;
 for(int l=1;l<=c;l++)if(I(l)*std::min(q,2*c-l)>I(u)*l+I(c)*(c-d))return false;
 // A9 symmetric mixed-incidence packing, applied to the inclusive lower bound d.
 int G=c-d;
 for(int l=G+1;l<=c;l++)for(int k=2*G;k<=std::min(b,c);k++)if(G*(k+l)<=k*l&&std::min(q,2*c-l)+2*std::min(q,b+c-k)>q)return false;
 // Erdos-Heilbronn restricted-sum lower bound when the ordinary graph is a clique.
 if(d==c-1&&u<std::min(q,2*c-3))return false;
 return true;
}
// Prime-specific exact strengthening of the scalar sieve. All degree tests use
// the inclusive lower bound d, so they are valid for ordinary degree d.
int ceildivI(I n,I d){return n<=0?0:(n+d-1)/d;}
int cappedSum(int x,int y,int k){return std::min(q,x+y-k);}
// All nonzero C-differences have r_C>=2d-u. The mixed capacity at r is
// bounded by the symmetric incidence lemma and A90's Pollard terminal bound.
bool weightedMixed(int b,int c,int d,int s){
 int u=q-s,G=c-d,rmin=std::max(1,2*d-u),Z=u-std::max(0,2*d-c);
 if(rmin>G){int L=std::min(q,2*c-1);if(L+std::min(q,b+c-1)>q)return false;
   if(2*G<=std::min(b,c)&&L+2*cappedSum(b,c,2*G)>q)return false;}
 for(int l=G+1;l<=c;l++)for(int k=1;k<=std::min(b,c);k++){
  // largest admissible alpha for min(l,r)+alpha*(min(k,e)+min(k,f))<=l.
  int an=l,ad=std::max(k,2*std::min(k,G));
  for(int r=rmin;r<=G;r++){
   if(Z<d)continue;int j=G-r,pmax=std::min({b,c,G});
   for(int a=j+1;a<=d;a++)pmax=std::min(pmax,a+(a*(Z-d))/(a-j));
   int cap=std::max(std::min(k,pmax),2*std::min(k,j));
   if(cap>0&&I(l-r)*ad<I(an)*cap){an=l-r;ad=cap;}
  }
  if(I(ad)*l*cappedSum(c,c,l)+I(2)*an*k*cappedSum(b,c,k)>I(ad)*l*q)return false;
 }
 return true;
}
// Repeated difference-set growth, near-period tail lower bound and mixed avoidance.
// A set of n elements has boundary <=rad in every direction of V-V (|V|=v).
// If boundary<avoid in a direction, it cannot support either mixed difference.
bool nearperiod(int n,int v,int rad,int avoid,int b,int c,int G){
 if(v<=1)return true;if(rad<0)return false;if(rad==0)return false; // prime and n<q
 int mixed=std::min(q,b+c-1),kMix=std::max(1,2*G);
 for(int j=1;j*rad<avoid;j++){
  int size=std::min(q,1+j*(2*v-2));
  if(size+mixed>q)return false;
  if(kMix<=std::min(b,c)&&size+2*cappedSum(b,c,kMix)>q)return false;
  if(size==q)break;
 }
 // Pollard on X-X: sum (r_X-(n-k))_+ <= k^2 when n+k<=q.
 for(int k=1;k<=std::min(n-1,q-n);k++){
  I low=k;int prev=1;
  for(int j=1;j*rad<k;j++){int size=std::min(q,1+j*(2*v-2));low+=I(size-prev)*(k-j*rad);prev=size;if(size==q)break;}
  if(low>I(k)*k)return false;
 }
 return true;
}
// An overlap direction maximizing r_B among all mixed directions exists.
// Different thresholds in collision selection (not restricted to k=l).
bool overlapStrong(int b,int c,int d,int s){
 int a=b+c,u=q-s,G=c-d,H=s-a-d;if(H<0)return false;
 int lmin=1;
 for(int k=1;k<=b;k++)for(int l=1;l<=std::min(b,c);l++)
  lmin=std::max(lmin,ceildivI(I(k)*l*(cappedSum(b,b,k)+cappedSum(b,c,l)-s),I(b)*c));
 for(int l=lmin;l<=std::min(b-1,H+1);l++){
  int z=std::min(u,s-a-l+1);if(z<d)continue;
  if(!nearperiod(a,l,H,d,b,c,G))continue;
  for(int e=std::max(1,b-l-H);e<=std::min(c,b-l);e++){
   int w=b-l-e,ymax=std::min(c,s-a-w);if(ymax<d)continue;
   // e>G forces Y=C by symmetric mixed incidence.
   if(e>G&&ymax<c)continue;
   bool ok=true;
   for(int k=1;k<=std::min(e,d);k++)if(I(k)*(ymax+e-k)>I(k)*z+I(e)*(ymax-d)){ok=false;break;}
   if(!ok)continue;
   // Good sums with an endpoint in P+h lie in Z+h. Outside Z+h,
   // good sums use only the remaining c-e vertices, while bad mass <=cG.
   for(int k=1;k<=c;k++)if(I(k)*cappedSum(c,c,k)>I(k)*z+std::min(I(c-e)*(c-e),I(std::min(k,c-e))*(u-z))+I(c)*G){ok=false;break;}
   if(!ok)continue;
   // Every pair of P translates into Z shares >=2d-z good Y partners;
   // every pair of Y translates shares >=2(e-G)-z good P partners.
   // Enumerate the actual Y size; use its maximum allowed value for no
   // monotonicity assumption in the near-period tests.
   for(int y=(e>G?c:d);y<=ymax;y++){
    int rY=y-std::max(0,2*d-z),rP=e-std::max(0,2*(e-G)-z);
    if(rY<0||rP<0)continue;
    if(!nearperiod(y,e,rY,y-G,b,c,G))continue;
    // r_P(v)>H+1 implies r_B(v)>H+1, precluding a mixed overlap.
    if(!nearperiod(e,y,rP,e-H-1,b,c,G))continue;
    return true;
   }
  }
 }
 return false;
}
bool scalarStrong(int b,int c,int d,int s){
 int a=b+c,u=q-s,ell=s-2*b-c+1;
 // A9 single-hull lemma: any A hull with ell holes gives inclusive degree<=ell+1.
 if(!ell&&d>1)return false; // Vosper or u<=1
 if(ell==1&&b>=4&&u>=4&&d>2)return false; // Hamidoune--Rodseth
 if(ell==2&&q>=53&&b>=5&&u>=5&&d>3)return false; // Hamidoune--Serra--Zemor
 if(!weightedMixed(b,c,d,s))return false;
 if(s>=3*b+c-2)return true; // disjoint remains possible
 return overlapStrong(b,c,d,s);
}
std::vector<Row> rows(){std::vector<Row> v;for(int b=1;b<q;b++)for(int c=2;b+c<=q;c++)for(int d=1;d<c;d++)for(int s=2*b+c-1;s<q;s++)if(scalar(b,c,d,s)&&scalarStrong(b,c,d,s))v.push_back({b,c,d,s});return v;}
int minenergy(int mass,int bins){if(!bins)return mass?1000000000:0;int k=mass/bins,rem=mass%bins;return bins*k*k+rem*(2*k+1);}
int energyNeed(int c,int d,int s){int ans=1000000000;for(int m=c*d;m<=c*c;m++)ans=std::min(ans,minenergy(m,q-s)+minenergy(c*c-m,s));return ans;}
// Pollard tail bound + cap on maximum oriented nonzero difference count.
int minMaxR(int n,int E){
 int P=n*(n-1)/2;
 for(int M=1;M<n;M++){
  int upper=n*n+2*P;
  for(int j=1;j<M;j++)upper+=4*std::min((n-j)*(n-j-1)/2,P*(M-j)/M);
  if(upper>=E)return M;
 }
 return n;
}
int needMaxR;
// In a least unsigned mask with +1 a most popular difference, the trailing
// zero gap is at least every internal gap adjacent to a nonsingleton run.
struct GapState{int last,run,before,largest;};
GapState gapAdd(GapState a,int x){int h=x-a.last-1;if(h){if(a.run>=2)a.largest=std::max(a.largest,h);a.run=1;a.before=h;}else{if(a.run==1)a.largest=std::max(a.largest,a.before);++a.run;}a.last=x;return a;}
U gapTail(U tail,GapState a){int hi=q-1-std::max(1,a.largest);return tail&(bit(hi+1)-1);}

bool canonical(U A,int maxr){
 // Among affine images with maximal difference normalized to +1 and a run start at 0,
 // choose the least mask. Such an image exists for every proper set of size >=2.
 for(int dd=1;dd<=q/2;dd++)if(r[dd]==maxr)for(int d:{dd,q-dd}){
  U starts=A&rot(A,-d)&~rot(A,d); // x+d in A, x-d not in A
  for(U v=starts;v;v&=v-1){int x=low(v);if(x==0&&d==1)continue;U W=0;for(U z=A;z;z&=z-1)W|=bit(mod((low(z)-x)*inv[d]));if(W<A)return false;}
 }
 return true;
}
struct Stats{U firstNodes=0,firstLeaves=0,canonical=0,secondNodes=0,secondLeaves=0,pruned=0,witnesses=0;};
Stats st; bool strictFound=false;std::set<std::pair<U,U>> emitted;
std::pair<U,U> paircanon(U B,U C){
 // Exact affine representative, with at least one point of C sent to 0.
 std::pair<U,U> best={FULL,FULL};
 for(U v=C;v;v&=v-1){int x=low(v);for(int d=1;d<q;d++){
  U BB=0,CC=0;for(U w=B;w;w&=w-1)BB|=bit(mod((low(w)-x)*d));for(U w=C;w;w&=w-1)CC|=bit(mod((low(w)-x)*d));best=std::min(best,std::pair<U,U>{BB,CC});
 }}return best;
}
void witness(U B,U C){U S=sumset(B|C,B);int b=pc(B),c=pc(C),s=pc(S),d=mindegree(C,S);if(I(den)*b*d<I(num)*s)return;auto k=paircanon(B,C);if(!emitted.insert(k).second)return;++st.witnesses;
 std::cout<<"WITNESS b="<<b<<" c="<<c<<" d="<<d<<" s="<<s<<" B=";printSet(k.first);std::cout<<" C=";printSet(k.second);std::cout<<" ratio="<<b*d<<'/'<<s<<'\n'<<std::flush;if(I(den)*b*d>I(num)*s)strictFound=true;
}
// ---------------- C-first: direct off-diagonal bad degree constraints -----------------
int csize,g,bmin,bmax,ccap[64],rangeCap[64][64],needEnergy;
U adj[64],singleS[64];
U forbidden(U C,U F){
 F|=C;
 for(int d=1;d<=q/2;d++)if(r[d]>=g+1){
  U P=rot(C,d),M=rot(C,-d);
  if(r[d]>g+1)F|=P|M;
  else F|=(P&~rot(C,2*d))|(M&~rot(C,-2*d));
 }
 return F;
}
U singletonPrune(U C,U P){
 U out=P;for(U v=P;v;v&=v-1){int x=low(v);if(!degrees(C,rot(C,x)|bit(mod(2*x)),g))out^=bit(x);}return out;
}
int colors(U P,int stop){int k=0;while(P&&k<stop){++k;U independent=P;while(independent){U x=independent&-independent;P^=x;independent^=x;independent&=~adj[low(x)];}}return P?stop:k;}
U cliqueCore(U P,int k){bool change=true;while(change){change=false;for(U v=P;v;v&=v-1){int x=low(v);if(pc(adj[x]&P)<k-1){P^=bit(x);change=true;}}}return P;}
void visitB(U C,U B,U P,U S){
 if(strictFound)return;++st.secondNodes;int n=pc(B),hi=std::min(bmax,n+pc(P));if(hi<bmin||pc(S)>rangeCap[std::max(n,bmin)][hi])return;
 if(n>=bmin&&ccap[n]>=pc(S)){++st.secondLeaves;witness(B,C);if(strictFound)return;}
 if(n==bmax||!P)return;
 if(n<bmin){P=cliqueCore(P,bmin-n);if(n+pc(P)<bmin||colors(P,bmin-n)<bmin-n)return;}
 while(P){if(n+pc(P)<bmin)break;U x=P&-P;P^=x;int a=low(x);U Q=P&adj[a];int maxn=std::min(bmax,n+1+pc(Q));if(maxn<bmin)continue;U T=S|rot(B,a)|singleS[a];if(pc(T)>rangeCap[std::max(bmin,n+1)][maxn]||!degrees(C,T,g))continue;visitB(C,B|x,Q,T);if(strictFound)return;}
}
void completeC(U C,U F){
 ++st.firstLeaves;U P=singletonPrune(C,FULL^F);if(pc(P)<bmin)return;int m=*std::max_element(r+1,r+q/2+1);if(!canonical(C,m))return;++st.canonical;
 for(U v=P;v;v&=v-1){int x=low(v);singleS[x]=rot(C,x)|bit(mod(2*x));adj[x]=0;}
 int smax=rangeCap[bmin][bmax];
 for(U v=P;v;v&=v-1){int x=low(v);for(U w=v&(v-1);w;w&=w-1){int y=low(w);U S=singleS[x]|singleS[y]|bit(mod(x+y));if(pc(S)<=smax&&degrees(C,S,g)){adj[x]|=bit(y);adj[y]|=bit(x);}}}
 P=cliqueCore(P,bmin);if(pc(P)<bmin||colors(P,bmin)<bmin)return;visitB(C,0,P,0);
}
void visitC(U C,U tail,int need,U F,int count,int E,int rmax,GapState GS){
 if(strictFound)return;++st.firstNodes;
 if(!need){if(r[1]==rmax&&E>=needEnergy)completeC(C,F);return;}
 while(pc(tail)>=need){U x=tail&-tail;tail^=x;int j=low(x),N=E,M=rmax;U CC=C|x;GapState GG=gapAdd(GS,j);U TT=gapTail(tail,GG);if(j>q-1-std::max(1,GG.largest)||pc(TT)<need-1){++st.pruned;continue;}
  for(U v=C;v;v&=v-1){int a=j-low(v);int d=std::min(a,q-a);N+=4*r[d]+2;M=std::max(M,++r[d]);}
  int maxr=r[1]+need-1,rem=csize*(csize-1)/2-(count+1)*count/2;
  if(maxr>=M&&maxr>=needMaxR&&N+2*rem*(2*maxr-1)>=needEnergy){U FF=forbidden(CC,F);if(pc(FF)<=q-bmin){if(need<=2||q-pc(FF)<=bmin+3)FF=FULL^singletonPrune(CC,FULL^FF);if(pc(FF)<=q-bmin)visitC(CC,TT,need-1,FF,count+1,N,M,GG);else ++st.pruned;}else ++st.pruned;}else ++st.pruned;
  for(U v=C;v;v&=v-1){int a=j-low(v);--r[std::min(a,q-a)];}if(strictFound)return;
 }
}
void cgroup(const std::vector<Row>& all,int c,int d){
 csize=c;g=c-1-d;bmin=q;bmax=0;needEnergy=1000000000;std::fill(ccap,ccap+64,-1);
 for(auto R:all)if(R.c==c&&R.d==d&&R.c<=R.b){bmin=std::min(bmin,R.b);bmax=std::max(bmax,R.b);ccap[R.b]=std::max(ccap[R.b],R.s);needEnergy=std::min(needEnergy,energyNeed(c,d,R.s));}
 if(bmax==0)return;needMaxR=minMaxR(c,needEnergy);
 for(int l=0;l<=q;l++)for(int h=l;h<=q;h++){rangeCap[l][h]=-1;for(int j=l;j<=h;j++)rangeCap[l][h]=std::max(rangeCap[l][h],ccap[j]);}
 std::cout<<"C-GROUP c="<<c<<" d="<<d<<" b="<<bmin<<".."<<bmax<<" energy="<<needEnergy<<'\n'<<std::flush;
 std::fill(r,r+64,0);r[1]=1;U C=3;U F=forbidden(C,C);visitC(C,FULL^3^bit(q-1),c-2,F,2,c*c+2,1,{1,2,0,1});
}
// ---------------- B-first: exact sumset closure and graph-core search ----------------
struct BGroup{int d,kmin,kmax,smax,bbcap;bool disjoint,overlap;};
int bsize,bbmax,bbEnergy;std::vector<BGroup> bgroups;
U activeB,Bplus[64],universe,overlapV;BGroup bg;std::unordered_set<U> seen;
U graphCore(U P,U S,int d){
 // Reflection x+y in S; graph loop excluded. Repeated deletion is monotone.
 bool change=true;
 while(change){change=false;if(pc(P)<=d)return 0;for(U v=P;v;v&=v-1){int x=low(v); // neighbors y with x+y outside S = (FULL^S)-x
   if(pc(P&rot(FULL^S,-x)&~bit(x))<d){P^=bit(x);change=true;}
  }}return P;
}
void trySmallC(U P,int k){
 if(strictFound)return;
 // Enumerate all C subsets of P of size >= k; exact S is recomputed.
 int n=pc(P);if(n<k)return;
 // Use deletion enumeration (at most n-k deletions); graph degree monotonic after adding colors is not used.
 auto dfs=[&](auto&& self,U C,U tail,int left)->void{
  if(strictFound)return;++st.secondLeaves;U T=sumset(activeB|C,activeB);if(pc(T)<=bg.smax&&mindegree(C,T)>=bg.d)witness(activeB,C);if(!left)return;
  for(U v=tail;v;v&=v-1){U x=v&-v;self(self,C^x,v^x,left-1);if(strictFound)return;}
 };dfs(dfs,P,P,n-k);
}
void closure(U S,U parentP){
 if(strictFound)return;if(!seen.insert(S).second)return;++st.secondNodes;
 int rem=bg.smax-pc(S);if(rem<0)return;
 U P=0,F=0;
 for(U v=parentP;v;v&=v-1){int x=low(v);int m=pc(Bplus[x]&~S);if(m<=rem){P|=bit(x);if(!m)F|=bit(x);}}
 if(pc(P)<bg.kmin)return;
 P=graphCore(P,S,bg.d);if(pc(P)<bg.kmin)return;
 if(bg.overlap&&!(P&overlapV))return;
 if(pc(P)<=bg.kmin+2){trySmallC(P,bg.kmin);return;}
 // Arc consistency: any x in a feasible target remains in the d-core after
 // its own mandatory translate is added; all other target vertices remain too.
 bool changed=true;
 while(changed){changed=false;
  for(U v=P&~F;v;v&=v-1){int x=low(v);U T=S|Bplus[x];U P2=graphCore(P,T,bg.d);
   if(pc(P2)<bg.kmin||!(P2&bit(x))){P^=bit(x);changed=true;}
  }
  if(changed){P=graphCore(P,S,bg.d);if(pc(P)<bg.kmin)return;if(bg.overlap&&!(P&overlapV))return;}
 }
 if(pc(P)<=bg.kmin+2){trySmallC(P,bg.kmin);return;}
 U CF=graphCore(P&F,S,bg.d);if(pc(CF)>=bg.kmin){witness(activeB,CF);if(strictFound)return;}
 if(!rem)return;
 // A target either was found in the free core or uses a non-free x. Any
 // n-k+1 vertices hit every k-subset of an n-pool. Restrict to a hitting
 // subset of non-free vertices when there are that many.
 U choices=P&~F;std::vector<std::pair<int,int>> order;
 for(U v=choices;v;v&=v-1){int x=low(v);order.push_back({pc(Bplus[x]&~S),x});}
 std::sort(order.begin(),order.end(),std::greater<std::pair<int,int>>());
 int limit=std::min((int)order.size(),pc(P)-bg.kmin+1);
 for(int j=0;j<limit;j++){int x=order[j].second;U T=S|Bplus[x];if(pc(T)>bg.smax)continue;
  U P2=graphCore(P,T,bg.d);if(pc(P2)<bg.kmin||!(P2&bit(x)))continue;
  closure(T,P2);if(strictFound)return;
 }
}
void completeB(U B,U S,int M){
 ++st.firstLeaves;if(!canonical(B,M))return;++st.canonical;activeB=B;
 for(int x=0;x<q;x++)Bplus[x]=rot(B,x);
 U base=FULL^B;overlapV=0;for(U v=base;v;v&=v-1)if(Bplus[low(v)]&S)overlapV|=v&-v;
 for(auto G:bgroups){if(pc(S)>G.bbcap)continue;bg=G;universe=G.disjoint?(base&~overlapV):base;if(pc(universe)<G.kmin)continue;seen.clear();closure(S,universe);if(strictFound)return;}
}
void visitSmallB(U B,U tail,int need,U S,int count,int E,int rmax,GapState GS){
 if(strictFound)return;++st.firstNodes;
 if(!need){if(r[1]==rmax&&E>=bbEnergy)completeB(B,S,rmax);return;}
 while(pc(tail)>=need){U x=tail&-tail;tail^=x;int j=low(x);GapState GG=gapAdd(GS,j);U TT=gapTail(tail,GG);if(j>q-1-std::max(1,GG.largest)||pc(TT)<need-1){++st.pruned;continue;}U T=S|rot(B,j)|bit(mod(2*j));if(pc(T)>bbmax){++st.pruned;continue;}int N=E,M=rmax;
  for(U v=B;v;v&=v-1){int a=j-low(v);int d=std::min(a,q-a);N+=4*r[d]+2;M=std::max(M,++r[d]);}
  int maxr=r[1]+need-1,rem=bsize*(bsize-1)/2-(count+1)*count/2;
  if(maxr>=M&&maxr>=needMaxR&&N+2*rem*(2*maxr-1)>=bbEnergy)visitSmallB(B|x,TT,need-1,T,count+1,N,M,GG);else ++st.pruned;
  for(U v=B;v;v&=v-1){int a=j-low(v);--r[std::min(a,q-a)];}if(strictFound)return;
 }
}
void bgroup(const std::vector<Row>& all,int b,int onlyd){
 bsize=b;bbmax=0;bgroups.clear();
 for(int d=1;d<q;d++)if(!onlyd||d==onlyd){BGroup G{d,q,0,0,0,false,false};bool dis=false,over=false;
  for(auto R:all)if(R.b==b&&R.d==d&&R.c>R.b){G.kmin=std::min(G.kmin,R.c);G.kmax=std::max(G.kmax,R.c);G.smax=std::max(G.smax,R.s);if(R.s>=3*b+R.c-2){dis=true;G.bbcap=std::max(G.bbcap,R.s-b-R.c+1);}if(R.s>=b+R.c+d){over=true;G.bbcap=std::max(G.bbcap,R.s);}}
  if(!G.kmax)continue;assert(dis||over);G.disjoint=!over;G.overlap=!dis;bgroups.push_back(G);bbmax=std::max(bbmax,G.bbcap);std::cout<<"B-GROUP b="<<b<<" d="<<d<<" c="<<G.kmin<<".."<<G.kmax<<" smax="<<G.smax<<" bbcap="<<G.bbcap<<" dis="<<G.disjoint<<" over="<<G.overlap<<'\n';
 }
 if(!bbmax)return;std::cout<<std::flush;bbEnergy=minenergy(b*b,bbmax);needMaxR=minMaxR(b,bbEnergy);std::fill(r,r+64,0);r[1]=1;visitSmallB(3,FULL^3^bit(q-1),b-2,7,2,b*b+2,1,{1,2,0,1});
}
int main(int argc,char**argv){
 if(argc<5){std::cerr<<"usage: ambient q numerator denominator (ratio >= 1) list|C|B [size] [degree, 0=all]\n";return 2;}q=atoi(argv[1]);num=atoi(argv[2]);den=atoi(argv[3]);if(q<5||q>63||!prime(q)||num<den||den<1)return 2;FULL=bit(q)-1;for(int d=1;d<q;d++)for(int k=1;k<q;k++)if(d*k%q==1){inv[d]=k;break;}
 auto all=rows();std::string mode=argv[4];int k=argc>5?atoi(argv[5]):0,d=argc>6?atoi(argv[6]):0;
 if(mode=="list"){std::set<std::pair<int,int>> C,B;for(auto R:all){if(R.c<=R.b)C.insert({R.c,R.d});else B.insert({R.b,R.d});}std::cout<<"rows="<<all.size()<<"\n";for(auto [c,e]:C)std::cout<<"C "<<c<<' '<<e<<'\n';for(auto [b,e]:B)std::cout<<"B "<<b<<' '<<e<<'\n';return 0;}
 auto start=std::chrono::steady_clock::now();if(mode=="C"&&k>=2&&d>=1)cgroup(all,k,d);else if(mode=="B"&&k>=2)bgroup(all,k,d);else return 2;
 double sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();std::cout<<"DONE "<<mode<<' '<<k<<' '<<d<<" firstNodes="<<st.firstNodes<<" firstLeaves="<<st.firstLeaves<<" canonical="<<st.canonical<<" secondNodes="<<st.secondNodes<<" secondLeaves="<<st.secondLeaves<<" pruned="<<st.pruned<<" witnesses="<<st.witnesses<<" strict="<<strictFound<<" sec="<<sec<<'\n';return strictFound?1:0;
}

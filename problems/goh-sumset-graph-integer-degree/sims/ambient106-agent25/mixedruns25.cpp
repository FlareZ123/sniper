// Exact mixed-fibre census for injective B,C,U in C2 x F_53.
// Input: A25 stage3 rows; argv: K b [shard-id shard-count] [max-run override].
// Output: complete counts and unresolved (relaxation-witness) rows. No floating point.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using W=uint64_t; constexpr int p=53; constexpr W ALL=(W(1)<<p)-1;
int pc(W x){return __builtin_popcountll(x);} int low(W x){return __builtin_ctzll(x);} W bit(int i){return W(1)<<i;}
W rot(W x,int r){r%=p;if(r<0)r+=p;return r?((x<<r)|(x>>(p-r)))&ALL:x;}
W plusset(W x,W y){if(pc(x)>pc(y))swap(x,y);W z=0;while(x){int i=low(x);x&=x-1;z|=rot(y,i);}return z;}
W shiftunion(W x,W y){W z=0;while(x){int i=low(x);x&=x-1;z|=rot(y,-i);}return z;}
struct R{array<int,15> a;int id;bool found=false;};
vector<R> rows;
int K,b,shard=0,nshards=1,runlim,minimum_m=100,minimum_d=100,maximum_h=0;
long long masks=0,rankdead=0,signs=0,fs=0,us=0,apools=0,cores=0,dfs_nodes=0,witnesses=0,early=0;
int minc[54][54],mind[54][54],minm[54][54];bool bp[54];
W bm,tm,b0,b1,bb0,bb1,dbl,anchors;
int eta,bc0;vector<W> bruns;int minm_b[54];
vector<int> by[54][54];
// exact C search; the four types are (pure0,pure1,mixed0,mixed1).
struct CSolver {
 W U[2], B[2], nbh[2][p][2];int d,need[4];W req[4];
 W proj[4];
 CSolver(W u0,W u1,W x0,W x1){U[0]=u0;U[1]=u1;B[0]=x0;B[1]=x1;
   W pm=x0|x1;proj[0]=proj[1]=ALL^pm;proj[2]=x1;proj[3]=x0;
   for(int a=0;a<2;a++)for(int x=0;x<p;x++)for(int j=0;j<2;j++)nbh[a][x][j]=rot(U[a^j],-x)&~(a==j?bit(x):0);
 }
 bool degree_core(W (&P)[4],W (&S)[4]){
  for(;;){bool changed=false;
   for(int t=0;t<4;t++){
    if(S[t]&~P[t]||pc(P[t])<need[t]||pc(S[t])>need[t])return false;
    if(pc(P[t])==need[t]&&S[t]!=P[t]){S[t]=P[t];changed=true;}
    if(pc(S[t])==need[t]&&P[t]!=S[t]){P[t]=S[t];changed=true;}
   }
   if(S[0]&S[1])return false;
   W p0=P[0]&~S[1],p1=P[1]&~S[0];if(p0!=P[0]||p1!=P[1]){P[0]=p0;P[1]=p1;changed=true;}
   if(pc(P[0]|P[1])<need[0]+need[1])return false;
   for(int t=0;t<4;t++){
    W cur=P[t];while(cur){int x=low(cur);W q=bit(x);cur^=q;int deg=0;
     for(int j=0;j<4;j++){
      W nn=nbh[t&1][x][j&1];int already=pc(S[j]&nn);
      int rest=need[j]-pc(S[j]);
      // If testing an unselected candidate, selecting it uses one type slot.
      if(j==t&&!(S[t]&q))rest--;
      if(rest<0){deg=-1000;break;}
      deg+=already+min(rest,pc((P[j]&~S[j])&nn));
     }
     if(deg<d){if(S[t]&q)return false;P[t]^=q;changed=true;}
    }
   }
   if(!changed)return true;
  }
 }
 bool dfs(W (&P0)[4],W (&S0)[4]){
  dfs_nodes++;W P[4],S[4];copy(P0,P0+4,P);copy(S0,S0+4,S);
  if(!degree_core(P,S))return false;
  int t=-1,x=-1,score=1000;
  for(int j=0;j<4;j++)if(P[j]!=S[j]){int z=pc(P[j])-pc(S[j]);if(z<score){score=z;t=j;x=low(P[j]&~S[j]);}}
  if(t<0)return true;
  W q=bit(x);S[t]|=q;if(dfs(P,S))return true;S[t]^=q;P[t]^=q;return dfs(P,S);
 }
 bool test(const R& r,W c0,W c1,W forced){
  auto a=r.a;d=a[3];need[0]=a[6]-a[13];need[1]=a[7]-a[12];need[2]=a[13];need[3]=a[12];
  W P[4]={c0&proj[0],c1&proj[1],c0&proj[2],c1&proj[3]};
  W S[4]={0,0,forced&B[1],forced&B[0]};
  for(int t=0;t<4;t++)if(need[t]<0||pc(P[t])<need[t]||(S[t]&~P[t])||pc(S[t])>need[t])return false;
  if(!degree_core(P,S))return false;cores++;return dfs(P,S);
 }
};
// U signs with common adjacent increment; signs opposite BB where BB represented.
void evaluate_U(W u0,W u1,int z){
 int uc0=pc(u0);auto &rr=by[bc0][uc0];if(rr.empty())return;
 if((u0&bb0)||(u1&bb1))return;
 us++;
 W forbidden0=0,forbidden1=0;int tick=0;
 // A must occupy at least p-maximum_h projections. Early double-forbidden cutoff.
 for(W q=bm;q;q&=q-1){int x=low(q);bool v=b1&bit(x);forbidden0|=rot(v?u1:u0,-x);forbidden1|=rot(v?u0:u1,-x);
   if((++tick&3)==0&&(pc(forbidden0&forbidden1)>maximum_h||pc(forbidden0)+pc(forbidden1)>2*p-b-minc[bc0][uc0]))return;
 }
 W c0=ALL&~forbidden0&~b0,c1=ALL&~forbidden1&~b1;
 W forced=bit(z)|bit((z+1)%p);
 if((forced&b0&~c1)||(forced&b1&~c0))return;
 if(pc(c0|c1)<minc[bc0][uc0]||pc((c0|c1)&bm)<minm[bc0][uc0])return;
 // Unweighted core, with minimum across all compatible rows. Each label U has one lift.
 int d=mind[bc0][uc0];bool ch;
 do{ch=false;W n0=c0,n1=c1;
  for(W q=c0;q;q&=q-1){int x=low(q);int k=pc(c0&rot(u0,-x))+pc(c1&rot(u1,-x))-(bool)(u0&bit(2*x%p));if(k<d){n0&=~bit(x);ch=true;}}
  for(W q=c1;q;q&=q-1){int x=low(q);int k=pc(c0&rot(u1,-x))+pc(c1&rot(u0,-x))-(bool)(u0&bit(2*x%p));if(k<d){n1&=~bit(x);ch=true;}}
  c0=n0;c1=n1;
  if((forced&b0&~c1)||(forced&b1&~c0)||pc(c0|c1)<minc[bc0][uc0]||pc((c0|c1)&bm)<minm[bc0][uc0])return;
 }while(ch);
 apools++;
 CSolver solver(u0,u1,b0,b1);
 for(int id:rr){R &r=rows[id];if(r.found)continue;if(pc(c0|c1)<r.a[1]||pc(c0)<r.a[6]||pc(c1)<r.a[7])continue;
   if(solver.test(r,c0,c1,forced)){r.found=true;witnesses++;cerr<<"RELAXATION_WITNESS row="<<id<<" B="<<b0<<","<<b1<<" U="<<u0<<","<<u1<<" anchor="<<z<<"\n";}
 }
}
void signs_U(W um,int z){
 // Each U run has one free sign bit unless BB imposes it.
 W f0=um&bb1,f1=um&bb0;
 if(eta?((f0&rot(f0,1))||(f1&rot(f1,1))):((f0&rot(f1,1))||(f1&rot(f0,1))))return;
 if((f0|f1)==um){evaluate_U(f0,f1,z);return;}
 W starts=um&~rot(um,1),base0=0,base1=0;pair<W,W> free[53];int nf=0;
 for(W r=starts;r;r&=r-1){int st=low(r),v=st,sgn=0;W r0=0,r1=0;
   do{(sgn?r1:r0)|=bit(v);sgn^=eta;v=(v+1)%p;}while(um&bit(v));
   bool ok=(r0&bb0)==0&&(r1&bb1)==0,opp=(r1&bb0)==0&&(r0&bb1)==0;
   if(!ok&&!opp)return;
   if(ok&&opp)free[nf++]={r0,r1};else if(ok){base0|=r0;base1|=r1;}else{base0|=r1;base1|=r0;}
 }
 for(int m=0;m<(1<<nf);m++){W a=base0,c=base1;for(int j=0;j<nf;j++)if(m>>j&1){a|=free[j].second;c|=free[j].first;}else{a|=free[j].first;c|=free[j].second;}evaluate_U(a,c,z);}
}
void check_F(W F,int z){
 fs++;
 // At least the required number of mixed centres must lie in the erosion F-B.
 if(minm_b[bc0]>2){W M=bm;for(W q=bm;q&&pc(M)>=minm_b[bc0];q&=q-1)M&=rot(F,-low(q));if(pc(M)<minm_b[bc0])return;}
 signs_U(ALL^F,z);
}
void add_F(W base,W opts,int left,int z){
 if(!left){check_F(base,z);return;}
 while(pc(opts)>=left){int x=low(opts);opts&=opts-1;add_F(base|bit(x),opts,left-1,z);}
}
void Bsign(W x0,W x1){
 b0=x0;b1=x1;bc0=pc(b0);if(!bp[bc0])return;signs++;
 // Only projectively double BB labels force full labels. Use exact support of each parity.
 bb0=plusset(b0,b0)|plusset(b1,b1);bb1=plusset(b0,b1);dbl=bb0&bb1;
 if(pc(dbl)>b+K)return;
 // BB supports in each parity may not exceed available occupied label counts for any U split.
 bool any=false;for(int u0=0;u0<=p-b-K;u0++)if(!by[bc0][u0].empty()&&pc(bb0)<=p-u0&&pc(bb1)<=b+K+u0){any=true;break;}if(!any)return;
 for(W zz=anchors;zz;zz&=zz-1){int z=low(zz);W f=rot(tm,z)|dbl;int extra=b+K-pc(f);if(extra<0)continue;add_F(f,ALL^f,extra,z);}
}
void process_B(const vector<int>& L,const vector<int>& G){
 // canonical rotations (translate A and translate U by twice as much).
 int k=L.size();for(int j=1;j<k;j++){for(int i=0;i<k;i++){auto a=pair(L[i],G[i]),c=pair(L[(i+j)%k],G[(i+j)%k]);if(a<c)break;if(a>c)return;}}
 masks++;if((masks-1)%nshards!=shard)return;
 bm=0;bruns.clear();int x=0;int cf[p]={};vector<pair<W,W>> alt;
 for(int i=0;i<k;i++){W m=0,a=0,c=0;for(int j=0;j<L[i];j++){m|=bit(x+j);cf[x+j]=(1<<i)|((j&1)<<k);(j&1?c:a)|=bit(x+j);}bm|=m;bruns.push_back(m);alt.push_back({a,c});x+=L[i]+G[i];}
 assert(x==p&&pc(bm)==b);
 tm=bm|rot(bm,1);anchors=bm&rot(bm,-1);if(!anchors)return;
 // Mixed anchor chosen z,z+1: possible relative shifts of further mixed centres.
 // When no additional labels can be chosen, this erosion is exact and z-independent.
 if(minimum_m>2){int rem=K-k;W E=0;if(!rem){E=ALL;for(W q=bm;q&&pc(E)>=minimum_m;q&=q-1)E&=rot(tm,-low(q));}else{for(int j=0;j<p;j++)if(pc(rot(bm,j)&~tm)<=rem)E|=bit(j);}
   if(pc(E)<minimum_m)return;
   W Z=0;for(W q=anchors;q;q&=q-1){int z=low(q);if(pc(rot(E,z)&bm)>=minimum_m)Z|=bit(z);}anchors=Z;if(!anchors)return;
 }
 // Uniform sign increments at any v whose two overlaps force alignment.
 // F contains T+z and |F|=b+K, so r_U(v) >= p-2(b+K)+r_T(v).
 int basis[16]={},rank=0;
 auto insert=[&](int w){while(w){int j=31-__builtin_clz((unsigned)w);if(basis[j])w^=basis[j];else{basis[j]=w;rank++;break;}}};
 for(int v=2;v<=(p-1)/2;v++){
   W pairs=bm&rot(bm,-v);int r=pc(pairs),q=max(0,p-2*(b+K)+pc(tm&rot(tm,-v)));
   if(r<=maximum_h||q<=maximum_h||r+q<=2*maximum_h+2)continue;
   int f=low(pairs),ref=cf[f]^cf[(f+v)%p];pairs&=pairs-1;
   for(;pairs;pairs&=pairs-1){int x=low(pairs);insert(ref^cf[x]^cf[(x+v)%p]);if(rank==k&&!bp[0]&&!bp[b]){rankdead++;return;}}
 }
 int freebits[16],nfree=0;for(int j=0;j<=k;j++)if(!basis[j])freebits[nfree++]=j;
 for(int h=0;h<(1<<nfree);h++){
   int m=0;for(int j=0;j<nfree;j++)if(h>>j&1)m|=1<<freebits[j];
   for(int j=0;j<=k;j++)if(basis[j]&&(__builtin_popcount((unsigned)(basis[j]&m))&1))m|=1<<j;
   eta=(m>>k)&1;W a=0,c=0;for(int j=0;j<k;j++)if(!eta){if(m>>j&1)c|=bruns[j];else a|=bruns[j];}else if(m>>j&1){a|=alt[j].second;c|=alt[j].first;}else{a|=alt[j].first;c|=alt[j].second;}Bsign(a,c);
 }
}
void comps(int n,int k,vector<int>& v,vector<vector<int>>& out){if(k==1){v.push_back(n);out.push_back(v);v.pop_back();return;}for(int i=1;i<=n-k+1;i++){v.push_back(i);comps(n-i,k-1,v,out);v.pop_back();}}
int main(int argc,char**argv){if(argc<4){cerr<<"usage K b rows [shard-id shard-count] [runlim]\n";return 2;}K=atoi(argv[1]);b=atoi(argv[2]);if(argc>=6){shard=atoi(argv[4]);nshards=atoi(argv[5]);}runlim=argc>=7?atoi(argv[6]):K;assert(nshards>0&&shard>=0&&shard<nshards&&runlim<=K);
 for(int i=0;i<54;i++){minm_b[i]=100;for(int j=0;j<54;j++)minc[i][j]=mind[i][j]=minm[i][j]=100;}
 ifstream in(argv[3]);array<int,15> a;while(in>>a[0]){for(int i=1;i<15;i++)in>>a[i];int m=a[12]+a[13],u=106-a[2],h=p-b-a[1]+m;
  if(a[0]!=b||a[2]-p-b!=K||m<2||a[10]||a[11]||a[14]||!(b-K>h&&u-K>h&&b+u-2*K>2*h+2))continue;
  // Optional improved run limit from representation energy: at least one pair in M has boundary <= floor(b*m*K/((b+K)*(m-1))).
  if(runlim<K&&b*m*K>(long long)(runlim+1)*(b+K)*(m-1)-1)continue;
  int i=a[4],j=p-a[8];assert(i>=0&&i<=b&&j>=0&&j<=u);int id=rows.size();rows.push_back({a,id,false});by[i][j].push_back(id);bp[i]=true;minc[i][j]=min(minc[i][j],a[1]);mind[i][j]=min(mind[i][j],a[3]);minm[i][j]=min(minm[i][j],m);minm_b[i]=min(minm_b[i],m);minimum_m=min(minimum_m,m);minimum_d=min(minimum_d,a[3]);maximum_h=max(maximum_h,h);
 }
 cerr<<"K="<<K<<" b="<<b<<" rows="<<rows.size()<<" minm="<<minimum_m<<" runlim="<<runlim<<" shard="<<shard<<"/"<<nshards<<"\n";
 if(rows.empty())return 0;
 for(int k=1;k<=runlim;k++){
  vector<vector<int>> LL,GG;vector<int> v;comps(b,k,v,LL);comps(p-b,k,v,GG);
  for(auto &L:LL)for(auto &G:GG)process_B(L,G);
  cerr<<"k="<<k<<" masks="<<masks<<" rankdead="<<rankdead<<" signs="<<signs<<" F="<<fs<<" U="<<us<<" pools="<<apools<<" cores="<<cores<<" dfs="<<dfs_nodes<<" witnesses="<<witnesses<<"\n";
 }
 for(auto&r:rows)if(r.found){cout<<"WITNESS";for(int x:r.a)cout<<' '<<x;cout<<'\n';}
 cout<<"DONE "<<K<<' '<<b<<' '<<shard<<' '<<nshards<<' '<<runlim<<' '<<rows.size()<<' '<<masks<<' '<<signs<<' '<<fs<<' '<<us<<' '<<apools<<' '<<cores<<' '<<dfs_nodes<<' '<<witnesses<<'\n';
}

#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;
const int N=10;
int edge[10][10];
vector<pair<int,int>> edges;
vector<int> cuts[2];
U cutmask[512];
int gen[10][9]; // cut representative with vertex 9 fixed positive; changing 8 of 9 except chosen generator, excluding dummy
int cut_index[512];
int reps[10][512]; // xor masks for R generators with arbitrary dummy on cuts modulo complement
int norm(int x){return x&512 ? x^1023 : x;}
void setup(){
 for(int i=0;i<10;i++)for(int j=i+1;j<10;j++){edge[i][j]=edge[j][i]=edges.size();edges.push_back({i,j});}
 for(int x=0;x<512;x++){
  cuts[popcount((unsigned)x)%2].push_back(x);
  U m=0;for(int e=0;e<45;e++){auto [i,j]=edges[e];if(((x>>i)^(x>>j))&1)m|=U(1)<<e;}cutmask[x]=m;
 }
 for(int d=0;d<10;d++){int k=0;for(int j=0;j<10;j++)if(j!=d)gen[d][k++]=norm(1023^(1<<d)^(1<<j));}
}
struct Stats{U matrices=0,parity=0,nonneg=0,candidate=0;array<U,25> byp{};};
Stats stats;
int h3min(int p){int h1min=max(0,(p-2)/2); // ceil((p-3)/2)
 for(int h1=h1min;h1<=p;h1++) if(66-2*p+h1>=0&&(66-2*p+h1)%3==0)return (66-2*p+h1)/3;
 return 1000;
}
void print_matrix(const array<int,45>& b,int eps,int d,int S,int p,int cnt){
 printf("SURV S=%d p=%d parity=%d dummy=%d candidates=%d b=",S,p,eps,d,cnt);
 for(int e=0;e<45;e++)printf("%d%s",b[e],e==44?"\n":",");fflush(stdout);
}
// Check the existence of enough potential g=3 sites, and basic capacity for all g.
// A necessary upper cap at x is min(floor(t(x)/2), min_y~x t(y),3).
// If g3 site chosen, all t(y)>=3. For any feasible H1,H2,H3, Hall-style
// nesting of g caps requires n3>=H3, n2+n3>=H2+H3, n1+n2+n3>=p+H3.
// Strengthen via Rg+2g+3f=t: f>0 requires t>=3. If f and g overlap,
// the overlap cost c is bounded by the energy slack. Here only use cap.
using B=__uint128_t;
int bitcount(B x){return popcount((U)x)+popcount((U)(x>>64));}
int first(B x){U u=(U)x;return u?countr_zero(u):64+countr_zero((U)(x>>64));}
B bit(int i){return B(1)<<i;}
// Greedy coloring of the compatibility graph gives an upper bound on clique size.
bool clique_at_least(B P,const vector<B>&adj,int target){
 if(target<=0)return true;
 if(bitcount(P)<target)return false;
 int order[128],color[128],n=0,c=0;B remaining=P;
 while(remaining){++c;B avail=remaining;while(avail){int v=first(avail);B b=bit(v);order[n]=v;color[n++]=c;remaining^=b;avail&=~(adj[v]|b);}}
 for(int i=n-1;i>=0;i--){if(color[i]<target)return false;int v=order[i];if(clique_at_least(P&adj[v],adj,target-1))return true;P&=~bit(v);}
 return false;
}
void evaluate(const array<int,45>& b,int S,int eps,const array<int,512>& t,int split){
 stats.nonneg++;
 int pmax=(468-S)/16;
 if(pmax<17)return;
 for(int d=0;d<10;d++){
  int count[4]={};vector<int> high;
  for(int x:cuts[eps]){int cap=min(3,t[x]/2);for(int i=0;i<9&&cap>=2;i++)cap=min(cap,t[x^gen[d][i]]);count[cap]++;if(cap==3)high.push_back(x);}
  if(count[3]<h3min(pmax))continue;
  assert(high.size()<=128);
  vector<B> adj(high.size());
  bool isgen[512]={};for(int i=0;i<9;i++)isgen[gen[d][i]]=true;
  for(int i=0;i<(int)high.size();i++)for(int j=i+1;j<(int)high.size();j++){
   int x=high[i],y=high[j];bool ok=true;
   if(isgen[x^y]&&(t[x]<9||t[y]<9))ok=false;
   if(ok)for(int u=0;u<9;u++){int z=x^gen[d][u];if(t[z]<6&&isgen[z^y]){ok=false;break;}}
   if(ok){adj[i]|=bit(j);adj[j]|=bit(i);}
  }
  B all=(B(1)<<high.size())-1;
  // p+c+3e/2=pmax, e even. If pmax-p<3, f simple;
  // |O|=20 then impossible: with 20 odd g sites, exactly 178 odd Rg values
  // would need one cancellation, but distinct R neighborhoods intersect in 0 or 2 sites.
  for(int p=17;p<=pmax;p++){
   bool ok=false;int need=1000;
   for(int h1=0;h1<=p;h1++){
    int n=66-2*p+h1;if(n<0||n%3)continue;int h3=n/3,h2=p-h1;
    if(h1+h3<20||(h1+h3==20&&pmax-p<3))continue;
    if(count[3]<h3||count[2]+count[3]<h2+h3||256-count[0]<p+h3)continue;
    need=min(need,h3);
   }
   if(need<=128&&clique_at_least(all,adj,need)){stats.byp[p]++;stats.candidate++;if(p>=21)print_matrix(b,eps,d,S,p,count[3]);}
  }
 }
}
// General signed pattern check using masks for magnitude classes.
void check(const array<int,45>& b,int S,int eps,int split){
 stats.matrices++;
 int sum=accumulate(b.begin(),b.end(),0);
 U pm[6]={},nm[6]={};for(int e=0;e<45;e++)if(b[e]>0)pm[b[e]]|=U(1)<<e;else if(b[e]<0)nm[-b[e]]|=U(1)<<e;
 auto val=[&](int x){int a=0;U m=cutmask[x];for(int j=1;j<=5;j++)if(pm[j]||nm[j])a+=j*(popcount(pm[j]&m)-popcount(nm[j]&m));return sum-2*a;};
 int v=val(cuts[eps][0]);if((v%8+8)%8!=3)return;
 stats.parity++;
 // Check low cardinality cuts first (and full complements via reps).
 array<int,512> t{};
 for(int x:cuts[eps]){int s=val(x);if(s>11)return;assert((s%8+8)%8==3);t[x]=(15-s)/4;}
 evaluate(b,S,eps,t,split);
}
void check0(U neg,int m){
 // all 45 b edges are +-1, degree congruence follows from Eulerian graph on vertices 1..9.
 int eps=-1; if(m%4==1)eps=0;else if(m%4==0)eps=1;else return;
 stats.matrices++;stats.parity++;
 array<int,512> t{};
 for(int x:cuts[eps]){
  int z=popcount((unsigned)x), c=z*(10-z);int v=45-2*m-2*c+4*popcount(neg&cutmask[x]);if(v>11)return;
  assert((v%8+8)%8==3);t[x]=(15-v)/4;
 }
 array<int,45>b;for(int e=0;e<45;e++)b[e]=(neg>>e&1)?-1:1;
 evaluate(b,180,eps,t,0);
}
void split0(U begin,U end){
 // normalize star at vertex 0 to +1. Negative edges on remaining nine form Eulerian graph,
 // because d0=9=1 mod4 and all vertex degrees must coincide modulo 4.
 // Arbitrary edges on 1..8 determine edges to 9 by even degree.
 U mask=0;vector<U> toggles;U incidence[10]={};
 for(int e=0;e<45;e++){auto [i,j]=edges[e];incidence[i]|=U(1)<<e;incidence[j]|=U(1)<<e;}
 for(int i=1;i<=8;i++)for(int j=i+1;j<=8;j++)toggles.push_back((U(1)<<edge[i][j])|(U(1)<<edge[i][9])|(U(1)<<edge[j][9]));
 U g=begin^(begin>>1);for(int i=0;i<28;i++)if(g>>i&1)mask^=toggles[i];
 for(U v=begin;v<end;v++){
  // Every Eulerian graph on the nine nonstar vertices has a labeling with nondecreasing degrees.
  int last=-1;bool ordered=true;for(int i=1;i<=9;i++){int d=popcount(mask&incidence[i]);if(d<last){ordered=false;break;}last=d;}
  if(ordered)check0(mask,popcount(mask));
  if(v+1<end)mask^=toggles[countr_zero(v+1)];
 }
}
// Enumerate signed complete-part graphs after switching each internal star to positive.
// Pair-cut integrality fixes all row sums in each part modulo 4.
vector<vector<pair<int,int>>> signs_for_part(const array<int,45>& absb,int start,int sz){
 vector<pair<int,int>> var;vector<pair<int,int>> fixed;
 int base[10]={};for(int i=start;i<start+sz;i++)for(int j=0;j<10;j++)if(j!=i)base[i]+=absb[edge[i][j]];
 for(int i=start;i<start+sz;i++)for(int j=i+1;j<start+sz;j++){
  int e=edge[i][j];if(i==start)fixed.push_back({e,absb[e]});else if(j!=start+sz-1)var.push_back({i,j});
 }
 // Enumerate all free signs except edges from each nonstar vertex to last.
 // d_i == d_start mod4 determines the omitted signs uniquely, as magnitude is odd.
 vector<vector<pair<int,int>>> ans;
 for(U mask=0;mask<(U(1)<<var.size());mask++){
  int cur[10];copy(base,base+10,cur);auto row=fixed;
  for(int k=0;k<(int)var.size();k++){auto [i,j]=var[k];int e=edge[i][j],a=absb[e];if(mask>>k&1){a=-a;cur[i]-=2*absb[e];cur[j]-=2*absb[e];}row.push_back({e,a});}
  for(int i=start+1;i<start+sz-1;i++){int j=start+sz-1,e=edge[i][j],a=absb[e];if((cur[i]-cur[start])%4){assert((cur[i]-cur[start])%2==0);a=-a;cur[i]-=2*absb[e];cur[j]-=2*absb[e];}row.push_back({e,a});}
  if((cur[start+sz-1]-cur[start])%4==0)ans.push_back(move(row));
 }
 return ans;
}
// Canonical bipartite crossing magnitude matrix under independent permutations.
// Each row is a vector of 0,1,2 (actual magnitudes 0,2,4); encode sorted columns in base 3.
uint64_t canon_cross(const vector<int>& a,int k){
 int l=10-k;vector<int> perm(k);iota(perm.begin(),perm.end(),0);uint64_t best=~U(0);
 do{vector<int> cols(l);for(int j=0;j<l;j++){int t=0;for(int i:perm)t=3*t+a[i*l+j];cols[j]=t;}sort(cols.begin(),cols.end());U z=0;int q=1;for(int i=0;i<k;i++)q*=3;for(int c:cols)z=z*q+c;best=min(best,z);}while(next_permutation(perm.begin(),perm.end()));return best;
}
vector<int> decode_cross(U z,int k){int l=10-k,q=1;for(int i=0;i<k;i++)q*=3;vector<int>a(k*l);for(int j=l-1;j>=0;j--){int c=z%q;z/=q;for(int i=k-1;i>=0;i--){a[i*l+j]=c%3;c/=3;}}return a;}
void cross_patterns(int k,int cost,int odd,int heavy,int pos,vector<int>&a,set<U>& out){
 if(odd==0&&heavy==0){out.insert(canon_cross(a,k));return;}
 if((int)a.size()-pos<odd+heavy)return;
 for(int j=pos;j<(int)a.size();j++){
  if(odd){a[j]=1;cross_patterns(k,cost,odd-1,heavy,j+1,a,out);a[j]=0;}
  if(heavy){a[j]=2;cross_patterns(k,cost,odd,heavy-1,j+1,a,out);a[j]=0;}
 }
}
void evaluate_abs(const array<int,45>& ab,int k,int S){
 int d0=0,d1=0;for(int j=1;j<10;j++)d0+=ab[edge[0][j]];for(int j=0;j<10;j++)if(j!=k)d1+=ab[edge[k][j]];
 int parity=(d0+d1)%4==0?0:1; // opposite residues for even domain, equal for odd domain
 auto a=signs_for_part(ab,0,k),b=signs_for_part(ab,k,10-k);
 vector<int> cross;for(int i=0;i<k;i++)for(int j=k;j<10;j++)if(ab[edge[i][j]])cross.push_back(edge[i][j]);
 for(auto&u:a)for(auto&v:b){array<int,45>s=ab;for(auto [e,x]:u)s[e]=x;for(auto [e,x]:v)s[e]=x;
  for(U mask=0;mask<(U(1)<<cross.size());mask++){
   for(int j=0;j<(int)cross.size();j++){int e=cross[j];s[e]=(mask>>j&1)?-ab[e]:ab[e];}
   // at most one parity class can satisfy t odd, as all degrees odd.
   int sum=accumulate(s.begin(),s.end(),0);int eps=-1;
   if(parity==0&&(sum%8+8)%8==3)eps=0;else if(parity==1&&((sum-2*d0)%8+8)%8==3)eps=1;
   if(eps>=0)check(s,S,eps,k);
  }
 }
}
void internal_patterns(array<int,45>& ab,const vector<int>& internal,int k,int baseS,int cost,int pos){
 evaluate_abs(ab,k,baseS);
 if(cost<2)return;
 for(int j=pos;j<(int)internal.size();j++){
  int e=internal[j];ab[e]=3;internal_patterns(ab,internal,k,baseS+32,cost-2,j+1);ab[e]=1;
  if(cost>=6){ab[e]=5;internal_patterns(ab,internal,k,baseS+96,cost-6,j+1);ab[e]=1;}
 }
}
void internal_patterns2(array<int,45>&ab,int baseS,int cost,const vector<int>& cross){
 // k=2, K<=5. At most two internal magnitude-3 edges; two require no cross edges.
 evaluate_abs(ab,2,baseS);
 if(cost<2)return;
 int sm=edge[0][1];ab[sm]=3;evaluate_abs(ab,2,baseS+32);
 if(cost>=4){assert(all_of(cross.begin(),cross.end(),[](int x){return x==0;}));int e=edge[2][3];ab[e]=3;evaluate_abs(ab,2,baseS+64);ab[e]=1;}
 ab[sm]=1;
 set<pair<int,int>> types;
 for(int i=2;i<10;i++)for(int j=i+1;j<10;j++){
  int x=3*cross[i-2]+cross[8+i-2],y=3*cross[j-2]+cross[8+j-2];if(x>y)swap(x,y);
  if(!types.insert({x,y}).second)continue;
  int e=edge[i][j];ab[e]=3;evaluate_abs(ab,2,baseS+32);
  if(cost>=4){assert(i==2&&j==3);int a=edge[2][4],d=edge[4][5];ab[a]=3;evaluate_abs(ab,2,baseS+64);ab[a]=1;ab[d]=3;evaluate_abs(ab,2,baseS+64);ab[d]=1;}
  ab[e]=1;
 }
}
void split(int k,int maxcost){
 int l=10-k;vector<int> a(k*l),internal;for(int i=0;i<10;i++)for(int j=i+1;j<10;j++)if((i<k)==(j<k))internal.push_back(edge[i][j]);
 int baseS=4*internal.size();
 for(int odd=0;odd<=maxcost;odd+=2)for(int heavy=0;odd+4*heavy<=maxcost;heavy++){
  int used=odd+4*heavy;set<U> pats;cross_patterns(k,used,odd,heavy,0,a,pats);
  fprintf(stderr,"k=%d odd=%d heavy=%d crosspatterns=%zu\n",k,odd,heavy,pats.size());
  for(U z:pats){auto c=decode_cross(z,k);array<int,45>ab{};for(int e:internal)ab[e]=1;for(int i=0;i<k;i++)for(int j=0;j<l;j++)ab[edge[i][k+j]]=2*c[i*l+j];if(k==2)internal_patterns2(ab,baseS+16*used,maxcost-used,c);else internal_patterns(ab,internal,k,baseS+16*used,maxcost-used,0);}
 }
}
int main(int argc,char**argv){setup();int k=argc>1?atoi(argv[1]):4;auto t=chrono::steady_clock::now();if(k==0){U b=argc>2?stoull(argv[2]):0,e=argc>3?stoull(argv[3]):(U(1)<<28);split0(b,e);}else split(k,argc>2?atoi(argv[2]):(k==4?7:5));fprintf(stderr,"matrices=%llu parity=%llu nonneg=%llu candidate=%llu seconds=%.3f\n",(unsigned long long)stats.matrices,(unsigned long long)stats.parity,(unsigned long long)stats.nonneg,(unsigned long long)stats.candidate,chrono::duration<double>(chrono::steady_clock::now()-t).count());for(int p=17;p<=24;p++)fprintf(stderr,"p=%d survivors=%llu\n",p,(unsigned long long)stats.byp[p]);}

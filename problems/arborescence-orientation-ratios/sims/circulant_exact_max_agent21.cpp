// Exact finite-order maximizer of the third power of a cycle.
// Build: g++ -O3 -std=c++17 circulant_exact_max_agent21.cpp -o check
// Run: ./check 0; ./check 1 9 25; ./check 2 9 16; ./check 3 9 15
// No floating-point arithmetic; do not compile with -DNDEBUG.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <vector>
#include <cstdint>
#include <cstdlib>
#include <numeric>
using namespace std;
using I=int64_t; using W=__int128_t;
const int MAX=26;
int N,n;
I pow3(int n){I p=1;while(n--)p*=3;return p;}
I forward(){I a=2,b=-2;for(int i=2;i<=N;i++){I c=-2*b-3*a;a=b;b=c;}return (pow3(N)+1-b)/6;}
// Bareiss elimination, lazy per-entry scaling. Each entry stores the numerator
// at last update and its then-current denominator. At step k current numerator
// = stored numerator * previous pivot / stored denominator, exactly.
I sparse_det(const int A[MAX][MAX]){
  const int m=N-1;
  I v[MAX][MAX], scale[MAX][MAX];
  for(int i=0;i<m;i++)for(int j=0;j<m;j++){v[i][j]=(i==j?3:-A[i+1][j+1]);scale[i][j]=1;}
  I prev=1;
  auto get=[&](int i,int j){if(!v[i][j])return I(0);W z=W(v[i][j])*prev;assert(z%scale[i][j]==0);return I(z/scale[i][j]);};
  for(int k=0;k<m;k++){
    I p=get(k,k);assert(p>0);
    if(k==m-1)return p;
    int rows[MAX],cols[MAX],nr=0,nc=0;I rvals[MAX],cvals[MAX];
    for(int i=k+1;i<m;i++)if(v[i][k]){rows[nr]=i;rvals[nr++]=get(i,k);}
    for(int j=k+1;j<m;j++)if(v[k][j]){cols[nc]=j;cvals[nc++]=get(k,j);}
    for(int ir=0;ir<nr;ir++)for(int jc=0;jc<nc;jc++){
      int i=rows[ir],j=cols[jc];W z=W(p)*get(i,j)-W(rvals[ir])*cvals[jc];assert(z%prev==0);z/=prev;assert(z>=-I(100000000000000000LL)&&z<=I(100000000000000000LL));v[i][j]=I(z);scale[i][j]=p;
    }
    prev=p;
  }
  abort();
}
I dense_det(const int A[MAX][MAX]){
 I a[MAX][MAX];int m=N-1;for(int i=0;i<m;i++)for(int j=0;j<m;j++)a[i][j]=(i==j?3:-A[i+1][j+1]);I prev=1;
 for(int k=0;k<m-1;k++){I p=a[k][k];assert(p>0);for(int i=k+1;i<m;i++)for(int j=k+1;j<m;j++){W z=W(p)*a[i][j]-W(a[i][k])*a[k][j];assert(z%prev==0);a[i][j]=I(z/prev);}prev=p;}return a[m-1][m-1];
}
int A[MAX][MAX];vector<int> comp;
I mx=0,ct=0,full=0, fw;vector<int>wit;
void clearA(){for(int i=0;i<N;i++)for(int j=0;j<N;j++)A[i][j]=0;}
bool canonical(const vector<int>& a){int m=a.size();for(int shift=1;shift<m;shift++){for(int i=0;i<m;i++){if(a[(i+shift)%m]<a[i])return false;if(a[(i+shift)%m]>a[i])break;}}return true;}
void comps(int left){
 if(!left){full++;if(!canonical(comp))return;ct++;clearA();for(int i=0;i<N;i++)for(int d=1;d<=3;d++)A[i][(i+d)%N]=1;
 int i=0;for(int d:comp){int j=(i+d)%N;A[i][j]=0;A[j][i]=1;i=j;}assert(i==0);
 I x=sparse_det(A);if(ct<=10||N<=10)assert(x==dense_det(A));if(x>mx){mx=x;wit=comp;}assert(x<fw);return;}
 for(int d=1;d<=3&&d<=left;d++){comp.push_back(d);comps(left-d);comp.pop_back();}
}
struct Tr{int t,m;array<int,3> out;array<array<int,3>,64> next;};vector<Tr> tr[64];
using Vec=array<I,64>;
int encode(int a,int b,int c){return a*16+b*4+c;}
array<int,3> decode(int x){return{x/16,x/4%4,x%4};}
void make(){
 int cross[6][2]={{-3,0},{-2,0},{-2,1},{-1,0},{-1,1},{-1,2}};
 for(int s=0;s<64;s++){int h=((s>>0)&1)+((s>>1)&1)+((s>>3)&1);for(int m=0;m<8;m++)if(__builtin_popcount(m)==h){
  Tr e;e.t=(((s>>2)&1)<<0)|(((s>>4)&1)<<1)|(((s>>5)&1)<<2)|(m<<3);e.m=m;int k=0;
  for(int j:{0,1,3})if(!((s>>j)&1))e.out[k++]=cross[j][0];
  for(int j=0;j<3;j++)if((m>>j)&1)e.out[k++]=j+1;assert(k==3);
  for(int x=0;x<64;x++){auto old=decode(x);for(int j=0;j<3;j++){int p=e.out[j],sink=p<0?old[p+3]:p+1;if(sink==1){e.next[x][j]=-1;continue;}auto sh=[&](int q){if(q==1)q=sink;return q>0?q-1:0;};e.next[x][j]=encode(sh(old[1]),sh(old[2]),sh(sink));}}
  tr[s].push_back(e);
 }}
}
I states=0,pruned=0;int init;vector<int> masks;
void cycd(int s,int pos,const Vec& a){
 states++;
 if(pos==N){if(s!=init)return;full++;if(!canonical(masks))return;ct++;clearA();for(int i=0;i<N;i++)for(int d=1;d<=3;d++){int j=(i+d)%N;if((masks[i]>>(d-1))&1)A[i][j]=1;else A[j][i]=1;}I x=sparse_det(A);if(ct<=10)assert(x==dense_det(A));mx=max(mx,x);assert(x<fw);return;}
 // First N-3 vertices form an ordinary interval. All root trees (root in
 // last three) choose no directed cycle in this interval. If bound < forward,
 // every orientation extension is safely discarded.
 if(pos<=N-3){I z=accumulate(a.begin(),a.end(),I(0));if(z*pow3(N-1-pos)<fw){pruned++;return;}}
 for(auto& e:tr[s]){Vec b{};if(pos<N-3){for(int x=0;x<64;x++)if(a[x])for(int y:e.next[x])if(y>=0)b[y]+=a[x];}else b=a;
  masks.push_back(e.m);cycd(e.t,pos+1,b);masks.pop_back();}
}
I upper_best[26], upper_words[26]; int upper_L;
void upper_dfs(int s,int pos,const Vec& a){
    I z=accumulate(a.begin(),a.end(),I(0));
    upper_best[pos]=max(upper_best[pos],z);upper_words[pos]++;
    if(pos==upper_L)return;
    for(auto& e:tr[s]){Vec b{};for(int x=0;x<64;x++)if(a[x])for(int y:e.next[x])if(y>=0)b[y]+=a[x];upper_dfs(e.t,pos+1,b);}
}
void upper(){
    const int lens[4]={0,23,14,13};const I maxima[4]={0,45500133726LL,2351016,739899};const I words[4]={0,7890588,6311683,11456352};
    for(int f=1;f<=3;f++){upper_L=lens[f];fill(begin(upper_best),end(upper_best),0);fill(begin(upper_words),end(upper_words),0);
        for(int s=0;s<64;s++)if(__builtin_popcount(s)==f){Vec a{};a[0]=1;upper_dfs(s,0,a);}
        assert(upper_best[upper_L]==maxima[f]&&upper_words[upper_L]==words[f]);
        assert(200*upper_best[upper_L]<99*pow3(upper_L));
        printf("upper flux%d L=%d words=%lld max=%lld\n",f,upper_L,(long long)upper_words[upper_L],(long long)upper_best[upper_L]);
    }
}
int main(int argc,char**argv){make();int kind=argc>1?atoi(argv[1]):1;if(kind==0){upper();return 0;}
 if(kind==1){int lo=argc>2?atoi(argv[2]):9,hi=argc>3?atoi(argv[3]):25;for(N=lo;N<=hi;N++){fw=forward();mx=ct=full=0;comps(N);printf("flux1 N=%d compositions=%lld necklaces=%lld max=%lld forward=%lld\n",N,(long long)full,(long long)ct,(long long)mx,(long long)fw);fflush(stdout);}}
 else{int lo=argc>2?atoi(argv[2]):15,hi=argc>3?atoi(argv[3]):16;for(N=lo;N<=hi;N++){fw=forward();mx=ct=full=states=pruned=0;for(init=0;init<64;init++)if(__builtin_popcount(init)==kind){Vec a{};a[0]=1;cycd(init,0,a);}printf("flux%d N=%d nodes=%lld pruned=%lld closed=%lld canonical=%lld max-survivor=%lld forward=%lld\n",kind,N,(long long)states,(long long)pruned,(long long)full,(long long)ct,(long long)mx,(long long)fw);fflush(stdout);}}
}

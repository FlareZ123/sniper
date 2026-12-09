// Exact necessary equilibrium-vertex spectrum using heavy/light elimination.
// Usage: spectrum_heavylight q t Dmax [Dmin] [DmaxJob]
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <numeric>
#include <algorithm>
#include <chrono>
#include <cstdlib>
using namespace std;
constexpr int N=10,P=1009; // exceeds bordered Hadamard bounds up to n=10 (522)
using V=array<int,N>;
struct Basis {
 int n,rank=0; array<V,N> b{};
 explicit Basis(int n_=0):n(n_){}
 void add(V a){for(int j=0;j<n;j++){int u=a[j]%P;if(!u)continue;if(!b[j][j]){b[j]=a;rank++;return;}int v=b[j][j];for(int c=j;c<n;c++)a[c]=(a[c]*v-b[j][c]*u+P*P)%P;}}
 void addMask(int m){V a{};for(int j=0;j<n;j++)a[j]=(m>>j)&1;add(a);}
 void addDiff(int m,int t){V a{};for(int j=0;j<n;j++)a[j]=((m>>j)&1)-((t>>j)&1)+P;add(a);}
 void join(const Basis& o){for(int j=0;j<n;j++)if(o.b[j][j])add(o.b[j]);}
};
int q,t,n,e,L,D,half,needHalf,capD; V w{},u{}; int ss[1<<N];
long long tested,basepass,chosen,full;
vector<int> groups[400]; vector<int> sums,lightRows; Basis base,gb[400];
int Hcount[400];
int positivePart(int x){return max(0,x);}
void output(int total){full++;cout<<q<<' '<<n<<' '<<D<<' '<<total;for(int j=0;j<L;j++)cout<<' '<<w[j];for(int j=e-1;j>=0;j--)cout<<' '<<D-u[j];vector<int> masks=lightRows;for(int j=0;j<e;j++)for(int m:groups[u[j]])masks.push_back(m|(1<<(L+e-1-j)));sort(masks.begin(),masks.end());cout<<' '<<masks.size();for(int m:masks)cout<<' '<<m;cout<<'\n';}
// u[] sorted (capacities of heavy groups); each chosen capacity is a light subset sum.
// At least e-1 (q=3,t<=5) or e (q=4,t<=5) can be matched to distinct singleton lights.
void selectHeavy(int j,int start,int sum,int matched,Basis b){
 if(j==e){int total=sum+e*D;int a=total-q*D;
  if(a<=0||a>=D)return;
  int E=(n-2*q)*D-2*a; // excess incidence mass times D, n=q+t0
  if(E<0)return;
  // Hall: deficiency <= floor(E/D), since each nonsingleton-heavy row has at least one excess.
  if((e-matched)*D>E)return;
  // half-light incidence lower bound: H >= 2*(q-e+a/D-E/D).
  if(half*D<2*((q-e)*D+a-E))return;
  int g=D;for(int i=0;i<L;i++)g=gcd(g,w[i]);for(int i=0;i<e;i++)g=gcd(g,u[i]);if(g!=1)return;
  chosen++;if(b.rank==L)output(total);return;
 }
 // sum currently light total minus previously chosen capacities.
 for(int k=start;k<(int)sums.size();k++){int v=sums[k];int remaining=e-j-1;
  // future capacities >=v, <=max cap. Thus final total can enter (qD,(q+1)D).
  if(sum-(remaining+1)*v+e*D<=q*D)break;
  if(sum-v-remaining*sums.back()+e*D>=(q+1)*D)continue;
  u[j]=v;int num=0;for(int i=0;i<j;i++)if(u[i]==v)num++;
  int add=(num<Hcount[v]);
  // deficiency lower bound by E< (n-2q)*D.
  if(j+1-(matched+add)>=n-2*q)continue;
  Basis c=b;c.join(gb[v]);
  selectHeavy(j+1,k,sum-v,matched+add,c);
 }
}
void check(int sum){tested++;half=0;for(int j=0;j<L;j++)if(2*w[j]==D)half++;
 if(half<needHalf)return;
 // Every no-heavy row has weight exactly D and mass q-e+gamma>0.
 if(sum<D)return;
 int nm=1<<L;ss[0]=0;lightRows.clear();sums.clear();for(int j=1;j<=capD;j++)groups[j].clear();
 for(int m=1;m<nm;m++){int j=__builtin_ctz((unsigned)m);int s=ss[m&(m-1)]+w[j];ss[m]=s;
  if(s==D)lightRows.push_back(m);
  else if(s<=capD)groups[s].push_back(m);
 }
 if(lightRows.empty())return;
 base=Basis(L);for(int m:lightRows)base.addMask(m);
 if(!e){int a=sum-q*D;if(a<=0||a>=D)return;int E=(n-2*q)*D-2*a;if(E<0||half*D<2*(q*D+a-E))return;int g=D;for(int i=0;i<L;i++)g=gcd(g,w[i]);if(g==1&&base.rank==L){chosen++;output(sum);}return;}
 Basis all=base;fill(Hcount,Hcount+capD+1,0);for(int j=0;j<L;j++)if(w[j]<=capD)Hcount[w[j]]++;
 for(int s=1;s<=capD;s++)if(!groups[s].empty() && (q!=4 || Hcount[s]>0)){
  sums.push_back(s);gb[s]=Basis(L);int first=groups[s][0];for(int m:groups[s])gb[s].addDiff(m,first);all.join(gb[s]);
 }
 if(all.rank<L||sums.empty())return;basepass++;
 // Each heavy row uses a nonempty light subset. Use chosen capacity difference spaces.
 selectHeavy(0,0,sum,0,base);
}
void rec(int i,int lo,int sum){
 if(i==L){check(sum);return;}
 int bound=D/2; if(i>=L-needHalf){if(D%2)return;w[i]=bound;rec(i+1,bound,sum+bound);return;}
 // Total light weight + e heavy weights (<eD) must exceed qD; and heavy >D/2.
 for(int x=lo;x<=bound;x++){
  if(sum+x+(L-i-1)*bound+e*(D-1)<=q*D)continue;
  if(sum+(L-i)*x+e*(bound+1)>=(q+1)*D)break;
  w[i]=x;rec(i+1,x,sum+x);
 }
}
int main(int argc,char**argv){q=atoi(argv[1]);t=atoi(argv[2]);int dmax=atoi(argv[3]),dmin=argc>4?atoi(argv[4]):2,djob=argc>5?atoi(argv[5]):dmax;
 // Bordered Hadamard bounds (floor), n=2..10.
 const int H[]={1,1,1,2,3,6,14,32,76,195,522};
 for(D=dmin;D<=min(dmax,djob);D++)for(n=q+1;n<=q+t;n++)if(D<=H[n])for(e=0;e<=q&&e<n;e++){
   L=n-e;capD=(D-1)/2;
   // Irreducible full support: E=n-2q-2gamma >=0, so n>2q.
   if(n<=2*q||L<2)continue;
   // H >= 2(q-e+gamma - (n-2q-2gamma)) > 2(3q-e-n).
   needHalf=max(0,2*(3*q-e-n)+1);if(needHalf>L||(D%2&&needHalf))continue;
   // q=4: full singleton matching eliminates all heavy variables. Half lights are constants.
   const int bound4[]={4,10,32,110,55};if(q==4 && D>bound4[e])continue;
   tested=basepass=chosen=full=0;rec(0,1,0);
   cerr<<q<<' '<<n<<' '<<D<<' '<<e<<' '<<tested<<' '<<basepass<<' '<<chosen<<' '<<full<<'\n';
 }
}

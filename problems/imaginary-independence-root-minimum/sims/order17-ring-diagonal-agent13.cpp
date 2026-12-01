// Exact clique-vector relaxation, positive diagonal peeling with exterior row totals.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <map>
#include <vector>
using namespace std; using I=long long; using A=array<int,20>;
int emin=0,emax=150;int n=17,r,m,K,C[20][20],KK[20][1000],Tur[20][20],h=2;
constexpr int W=8;int wr[W]={1,0,1,1,2,2,1,1},wi[W]={0,1,1,-1,1,-1,2,-2},ring[W][10][13],rootval[W][20];
int bin(int a,int b){return a>=b&&b>=0?C[a][b]:0;}
struct Deg{A p{},kt{},loMom{},hiMom{};int total=0,tri=0,npair=0,minTri[40]{};uint16_t cap[10][13][13]{},interval[10][13][13]{};};vector<Deg> all;
void init(){for(int i=0;i<20;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}for(int s=1;s<=m;s++)for(int a=0;a<=bin(m,s);a++){int q=a,b=m,v=0;for(int j=s;j>=1&&q;j--){while(bin(b,j)>q)b--;q-=bin(b,j);v+=bin(b,j+1);b--;}assert(q==0);KK[s][a]=v;}int pow=1;for(int j=r;j>=0;j--){if(j/2<r/2&&j%2==1)pow*=h;int sig=(j/2%2)?-1:1;for(int w=0;w<W;w++)rootval[w][j]=pow*sig*(j%2?wi[w]:wr[w]);}
 for(int s=2;s<=K;s++)for(int d=0;d<=r-s;d++)for(int w=0;w<W;w++)for(int j=0;j<=d;j++)ring[w][s][d]+=bin(d,j)*rootval[w][s+j];
 for(int v=0;v<=m;v++){A z{};z[0]=1;for(int i=0;i<K;i++){int a=(v+i)/K;for(int s=i+1;s>=1;s--)z[s]+=a*z[s-1];}for(int s=1;s<=K;s++)Tur[v][s]=z[s];}}
int sqmin(vector<int> v,int sum){int left=sum-accumulate(v.begin(),v.end(),0);assert(left>=0);while(left--){auto i=min_element(v.begin(),v.end());++*i;}int z=0;for(int a:v)z+=a*a;return z;}
void degrees(int d,int rem,Deg&x){if(d==r-1){x.p[d]=rem;vector<int>v;for(int i=0;i<r;i++)for(int j=0;j<x.p[i];j++)v.push_back(i);assert((int)v.size()==m);x.total=accumulate(v.begin(),v.end(),0);x.tri=0;for(int i:v)x.tri+=bin(i,2);int t=0;for(int i=r-1;i>=0;i--)x.kt[i]=t+=x.p[i];
 for(int s=2;s<=K;s++)for(int l=0;l<=r-s;l++)for(int u=l;u<=r-s;u++)x.cap[s][l][u]=x.interval[s][l][u]=0;
 vector<int>low,high;for(int mask=1;mask<(1<<m);mask++){int s=__builtin_popcount((unsigned)mask);if(s<2||s>K)continue;int lo=0,hi=r-s;for(int i=0;i<m;i++)if(mask>>i&1){lo+=v[i];hi=min(hi,v[i]);}lo=max(0,lo-(s-1)*r);if(lo>hi)continue;x.interval[s][lo][hi]++;if(s==2){low.push_back(lo);high.push_back(hi);}for(int l=0;l<=hi;l++)for(int u=max(l,lo);u<=r-s;u++)x.cap[s][l][u]++;}
 sort(low.begin(),low.end());sort(high.rbegin(),high.rend());x.npair=low.size(); // row totals capped by possible pairs
 // store moments separately via arrays below (max 36)
 int sum=0;for(int j=0;j<r;j++)sum+=x.p[j]*j;
 int core=sqmin(vector<int>(r,r-1),r*(r-1)+sum);for(int e=0;e<=x.npair;e++){int s=core+sqmin(v,sum+2*e)-n*(bin(r,2)+sum+e)+n-2;x.minTri[e]=max(0,(s+2)/3);}
 all.push_back(x);x.p[d]=0;return;}for(int a=0;a<=rem;a++){x.p[d]=a;degrees(d+1,rem-a,x);}x.p[d]=0;}
A P,Q,F; struct Node{ A lo{},hi{}; map<int,int> child; int count=0; };vector<Node> trie(1);int roots[150];
int newnode(){trie.emplace_back();return int(trie.size())-1;}
void add(int nd,int L,const A&p){if(!trie[nd].count){trie[nd].lo=p;trie[nd].hi=p;}else for(int j=0;j<=r;j++){trie[nd].lo[j]=min(trie[nd].lo[j],p[j]);trie[nd].hi[j]=max(trie[nd].hi[j],p[j]);}++trie[nd].count;if(L<3)return;auto it=trie[nd].child.find(p[L]);int ch;if(it==trie[nd].child.end()){ch=newnode();trie[nd].child[p[L]]=ch;}else ch=it->second;add(ch,L-1,p);}int H[10][13],tail[10][13],edgecount;const Deg* X;I profiles=0,pairs=0,nodes=0,parts=0,passed=0,kept=0;vector<A> ext[40];
// For every row, remaining degree range and number of chosen exterior sets,
// exact lower/upper support bounds from one independently chosen value in each subset interval.
int rblo[W][10][13][130],rbhi[W][10][13][130],rbsize[10][13];
void makerb(){for(int s=2;s<=K;s++)for(int d=0;d<=r-s;d++){rbsize[s][d]=X->cap[s][0][d];for(int w=0;w<W;w++){vector<int>a,b;for(int l=0;l<=d;l++)for(int u=l;u<=r-s;u++){int c=X->interval[s][l][u];if(!c)continue;int lo=ring[w][s][l],hi=lo;for(int t=l+1;t<=min(u,d);t++){lo=min(lo,ring[w][s][t]);hi=max(hi,ring[w][s][t]);}for(int j=0;j<c;j++){a.push_back(lo);b.push_back(hi);}}assert((int)a.size()==rbsize[s][d]);sort(a.begin(),a.end());sort(b.rbegin(),b.rend());rblo[w][s][d][0]=rbhi[w][s][d][0]=0;for(int j=1;j<=(int)a.size();j++){rblo[w][s][d][j]=rblo[w][s][d][j-1]+a[j-1];rbhi[w][s][d][j]=rbhi[w][s][d][j-1]+b[j-1];}}}}
int cnt(int s,int d){if(s==1)return X->kt[d];if(s>K||d>r-s)return 0;return tail[s][d];}
// All higher total-size diagonals fixed. Q is the positive coefficient residual.
bool dfs(int L,int nd);
bool leaf(){assert(tail[2][0]==edgecount);for(int s=2;s<=K;s++)assert(tail[s][0]==F[s]);for(int j=0;j<=r;j++)assert(Q[j]==P[j]);
 for(int j=0;j<=r-2;j++){I prev=0;for(int d=j;d<r;d++)prev+=I(X->p[d])*bin(d,j);for(int s=2;s<=K;s++){I val=0;for(int d=j;d<=r-s;d++)val+=I(H[s][d])*bin(d,j);if(s*val>(m-s+1)*prev)return false;prev=val;}}
 ++passed;cout<<"PROFILE ";for(int j=0;j<=r;j++)cout<<P[j]<<' ';cout<<" p=";for(int d=0;d<r;d++)cout<<X->p[d]<<',';for(int s=2;s<=K;s++){cout<<" s"<<s<<'=';for(int d=0;d<=r-s;d++)cout<<H[s][d]<<',';}cout<<'\n';return true;}
bool part(int L,int s,int rem,const A&lo,const A&hi,const A&slo,const A&shi,int ch){++parts;if(s>min(K,L)){if(rem)return false;return dfs(L-1,ch);}int d=L-s;bool found=false;int a=max(lo[s],rem-shi[s+1]),b=min(hi[s],rem-slo[s+1]);for(int j=0;j<=d;j++)b=min(b,(trie[ch].hi[s+j]-Q[s+j])/bin(d,j));for(int v=a;v<=b;v++){H[s][d]=v;tail[s][d]=v+cnt(s,d+1);for(int j=0;j<=d;j++)Q[s+j]+=v*bin(d,j);if(part(L,s+1,rem-v,lo,hi,slo,shi,ch))found=true;for(int j=0;j<=d;j++)Q[s+j]-=v*bin(d,j);}H[s][d]=tail[s][d]=0;return found;}
bool dfs(int L,int nd){++nodes;if(L==1){P=trie[nd].lo;return leaf();}if(L==2){int v=F[2]-cnt(2,1);if(v<0||v>X->cap[2][0][0]||Q[2]+v!=trie[nd].lo[2])return false;H[2][0]=v;tail[2][0]=F[2];Q[2]+=v;P=trie[nd].lo;bool ok=leaf();Q[2]-=v;H[2][0]=tail[2][0]=0;return ok;}int up=min(K,L);A lo{},hi{},slo{},shi{},qlo{},qhi{};
 // Check root cancellation before the more expensive binomial moment bounds.
 int lefts[10];for(int s=2;s<=up;s++){int d=L-s,left=F[s]-cnt(s,d+1);if(left<0||left>rbsize[s][d])return false;lefts[s]=left;}
 for(int w=0;w<W;w++){int v=0;for(int j=0;j<=r;j++)v+=Q[j]*rootval[w][j];int l=v,u=v;for(int s=2;s<=up;s++){int d=L-s,left=lefts[s];l+=rblo[w][s][d][left];u+=rbhi[w][s][d][left];}if(l>0||u<0)return false;}

 // Bounds on all unassigned coefficient contributions via binomial tail sums.
 for(int s=2;s<=up;s++){int d=L-s,v=X->kt[d],past=cnt(s,d+1),higher=cnt(s+1,d),left=F[s]-past;int maxc=min({Tur[v][s],int(X->cap[s][d][r-s]),F[s]});if(left<0||left>X->cap[s][0][d])return false;
 if(s>2){int a=min({Tur[v][s-1],int(X->cap[s-1][d][r-s+1]),F[s-1]});maxc=min(maxc,KK[s-1][a]);}
 hi[s]=min({maxc-past,int(X->cap[s][d][d]),left});int acc=0;for(int u=d+1;u<=r-s;u++){acc+=H[s][u];hi[s]=min(hi[s],int(X->cap[s][d][u])-acc);}if(hi[s]<0)return false;
 int minc=0;if(higher){if(v<=s)return false;minc=(higher*(s+1)+v-s-1)/(v-s);while(minc<=maxc&&KK[s][minc]<higher)minc++;}lo[s]=max({0,minc-past,left-(d?int(X->cap[s][0][d-1]):0)});if(lo[s]>hi[s])return false;
 qlo[s]+=left;qhi[s]+=left;
 for(int t=1;t<=d;t++){int l=max(0,left-int(X->cap[s][0][t-1])),u=min({left,int(X->cap[s][t][d]),Tur[X->kt[t]][s]-past});if(t==d){l=max(l,lo[s]);u=min(u,hi[s]);}if(l>u)return false;for(int j=1;j<=t;j++){qlo[s+j]+=l*bin(t-1,j-1);qhi[s+j]+=u*bin(t-1,j-1);}}
 }
 for(int j=2;j<=L;j++)if(Q[j]+qlo[j]>trie[nd].hi[j]||Q[j]+qhi[j]<trie[nd].lo[j])return false;
 for(int s=up;s>=2;s--){slo[s]=slo[s+1]+lo[s];shi[s]=shi[s+1]+hi[s];}bool found=false;for(auto [c,ch]:trie[nd].child){int rem=c-Q[L];if(rem<slo[2]||rem>shi[2])continue;bool ok=true;for(int j=2;j<=L;j++)if(Q[j]+qlo[j]>trie[ch].hi[j]||Q[j]+qhi[j]<trie[ch].lo[j])ok=false;if(ok&&part(L,2,rem,lo,hi,slo,shi,ch))found=true;}return found;}
void process(){for(int e=emin;e<emax;e++)if(roots[e]){int nd=roots[e];++profiles;for(auto&x:all){edgecount=e-bin(r,2)-x.total;if(edgecount<0||edgecount>x.npair||ext[edgecount].empty()||trie[nd].hi[3]<x.minTri[edgecount])continue;int diff=trie[nd].hi[3]-bin(r,3)-x.tri;if(diff<0)continue;int maxqmom=0;for(int k=1;k<=r-2;k++)maxqmom+=min(edgecount,Tur[x.kt[k]][2]);
 for(int j=0;j<=r;j++){Q[j]=bin(r,j);if(j)for(int d=j-1;d<r;d++)Q[j]+=x.p[d]*bin(d,j-1);}bool ok=true;for(int j=0;j<=r;j++)if(Q[j]>trie[nd].hi[j])ok=false;if(!ok)continue;A base=Q;X=&x;bool made=false;
 for(const auto&f:ext[edgecount]){F=f;if(diff<F[3]||trie[nd].lo[3]>Q[3]+maxqmom+F[3])continue;bool good=true;for(int s=2;s<=K;s++)if(F[s]+Q[s]>trie[nd].hi[s]||F[s]>x.cap[s][0][r-s])good=false;if(!good)continue;if(!made){makerb();made=true;}Q=base;++pairs;I before=passed;dfs(r,nd);if(passed>before)++kept;}}
 cerr<<"e="<<e<<" P="<<trie[nd].count<<" pairs="<<pairs<<" nodes="<<nodes<<" parts="<<parts<<" pass="<<passed<<endl;}}
int main(int argc,char**argv){r=atoi(argv[1]);m=n-r;K=atoi(argv[3]);if(argc>=6)h=atoi(argv[5]);if(argc>=7)emin=atoi(argv[6]);if(argc>=8)emax=atoi(argv[7]);assert(r>=3&&r<=12&&m<=9&&K>=2&&K<=min(m,r));init();Deg x;degrees(0,m,x);cerr<<"degree profiles="<<all.size()<<endl;ifstream ex(argv[4]);A f{};int count=0;while(ex>>f[2]){for(int s=3;s<=K;s++)ex>>f[s];ext[f[2]].push_back(f);++count;}cerr<<"exterior vectors="<<count<<endl;assert(count>0);ifstream in(argv[2]);int countp=0;while(in>>P[0]){for(int j=1;j<=r;j++)in>>P[j];if(!roots[P[2]])roots[P[2]]=newnode();add(roots[P[2]],r,P);++countp;}cerr<<"P="<<countp<<" trie="<<trie.size()<<endl;process();cerr<<"DONE P="<<countp<<" pairs="<<pairs<<" nodes="<<nodes<<" parts="<<parts<<" pass="<<passed<<" distinct_P_p_F="<<kept<<endl;}

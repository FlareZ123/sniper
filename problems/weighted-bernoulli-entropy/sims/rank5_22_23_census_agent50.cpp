#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <cassert>
using namespace std;using I=long long;using A=array<int,5>;
I C[64][64]{},E[64]{};int pc[32],pw3[6]={1,3,9,27,81,243};
int N=23;A a{},cap{};int P=0,L=0;vector<int>masks;int mult[32]{},hK[32]{},aJ[32]{};bool hit[32][32]{};I tuple_count=0,tuples_fail=0,profiles=0,fail=0,maxbound=0,nodes=0,pruned=0;ofstream out;int part=0,parts=1;
int choose(int n,int k){int z=1;for(int j=1;j<=k;j++)z=z*(n-j+1)/j;return z;}
struct G{int J,h,num;};
I best(){int h[32];fill(h,h+32,1000);for(int K=1;K<32;K++)if(K&P)h[K&P]=min(h[K&P],hK[K]);G v[64];int l=0,s=pc[P];for(int J=P;J;J=(J-1)&P)for(int k=0;k<=5-s;k++)v[l++]={J,max({2,h[J],aJ[J]+k}), (1<<(pc[J]-1+k))*choose(5-s,k)};sort(v,v+l,[](G a,G b){return a.h<b.h;});I ans=1LL<<60;for(int Q=P;Q;Q=(Q-1)&P){int r=5-pc[Q];I z=r<4?1000000LL*r:(N-a[__builtin_ctz((unsigned)Q)]>=23?4000000:E[N-a[__builtin_ctz((unsigned)Q)]]);int left=pc[Q]==1?45:70-r;for(int i=0;i<l;i++){auto g=v[i];if(g.J&Q){int m=min(left,g.num);assert(g.h<=N);z+=I(m)*C[N][g.h];left-=m;if(!left)break;}}ans=min(ans,z);if(ans<=1000000LL*N)return ans;}return ans;}
bool connected(){int reach=1;for(;;){int old=reach;for(int M:masks)if(mult[M]&&(M&reach))reach|=M;if(reach==old)return reach==31;}}
bool canonical(){A p={0,1,2,3,4};do{bool ok=true;for(int i=0;i<5;i++)if(a[i]!=a[p[i]]){ok=false;break;}if(!ok)continue;for(int M:masks){int z=0;for(int i=0;i<5;i++)if(M>>i&1)z|=1<<p[i];if(mult[M]!=mult[z]){if(mult[M]<mult[z])return false;break;}}}while(next_permutation(p.begin(),p.end()));return true;}
void profile(){profiles++;I z=best();maxbound=max(maxbound,z);if(z>1000000LL*N && connected() && canonical()){fail++;out<<N;for(int x:a)out<<' '<<x;for(int M:masks)out<<' '<<mult[M];out<<' '<<z<<'\n';}}
void rec(int i,int rem,int extra){nodes++;if(!rem){profile();return;}if(i==(int)masks.size()||extra<0)return;int sum=0;for(int x:cap)sum+=x;if(sum<2*rem)return;
 if(i>=5 && rem<=8 && best()<=1000000LL*N){pruned++;return;}
 int M=masks[i],w=pc[M],mx=rem;if(w>2)mx=min(mx,extra/(w-2));for(int j=0;j<5;j++)if(M>>j&1)mx=min(mx,cap[j]);for(int c=0;c<=mx;c++){mult[M]=c;for(int j=0;j<5;j++)if(M>>j&1)cap[j]-=c;for(int K=1;K<32;K++)if(hit[M][K])hK[K]+=c;rec(i+1,rem-c,extra-c*(w-2));for(int K=1;K<32;K++)if(hit[M][K])hK[K]-=c;for(int j=0;j<5;j++)if(M>>j&1)cap[j]+=c;}mult[M]=0;}
void check_tuple(){int sum=0;P=0;for(int i=0;i<5;i++){sum+=a[i];if(a[i])P|=1<<i;}if(sum<2*N-40||sum>=N)return;if(tuple_count++%parts!=part)return;fill(aJ,aJ+32,0);for(int J=1;J<32;J++)for(int i=0;i<5;i++)if(J>>i&1)aJ[J]+=a[i];for(int K=1;K<32;K++)hK[K]=aJ[K&P];if(best()<=1000000LL*N)return;tuples_fail++;for(int M:masks)for(int K=1;K<32;K++){int k=M&K;hit[M][K]=pc[k]==1||((k&~P)==0&&(pc[k]&1));}for(int i=0;i<5;i++)cap[i]=8-a[i];L=N-sum;I prev=profiles,prevf=fail;rec(0,L,sum-(2*N-40));cerr<<"tuple";for(int x:a)cerr<<' '<<x;cerr<<" profiles "<<profiles-prev<<" fail "<<fail-prevf<<endl;}
void tuples(int i,int lo){if(i==5){check_tuple();return;}for(int x=lo;x<=7;x++){a[i]=x;tuples(i+1,x);}}
int main(int argc,char**argv){assert(argc==3||argc==5);N=atoi(argv[1]);assert(N==22||N==23);if(argc==5){part=atoi(argv[3]);parts=atoi(argv[4]);assert(part>=0&&part<parts);}out.open(argv[2]);assert(out);for(int i=0;i<32;i++)pc[i]=__builtin_popcount((unsigned)i);for(int i=1;i<32;i++)if(pc[i]>=2)masks.push_back(i);sort(masks.begin(),masks.end(),[](int a,int b){return pc[a]!=pc[b]?pc[a]>pc[b]:a<b;});ifstream f("/tmp/curvature_cost.txt");int n,h,d;I c;while(f>>n>>h>>d>>c)C[n][h]=max(C[n][h],c);I sp[]={9985922,9940397,9213479,7778887,6688648,5199753,3832210,3369940,2914143,2543866,2194499,2021541};I r3[]={2267582,1931823,1658574,1380413,1255499};for(n=5;n<=25;n++){if(n<=8)E[n]=4000000;else if(n<=13)E[n]=1000000LL*n;else{I short3=n>=17&&n<=21?r3[n-17]:3000000;E[n]=max({4000000LL,sp[n-14],3000000LL+16*C[n][8], n<=21?short3+22*C[n][8]:0LL});}}for(int h=2;h<=N;h++){assert(C[N][h]);if(h>2)assert(C[N][h]<=C[N][h-1]);}tuples(0,0);cout<<"N "<<N<<" tuples "<<tuple_count<<" tuple residual "<<tuples_fail<<" nodes "<<nodes<<" pruned "<<pruned<<" profiles "<<profiles<<" failures "<<fail<<" maxbound "<<maxbound<<endl;}

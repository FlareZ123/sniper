#include <bits/stdc++.h>
#include <omp.h>
using namespace std;using U=uint64_t;using W=__uint128_t;using L=int64_t;
constexpr int N=44,G=19,S=45; // 8 triples, 9 pairs, 2 singletons; final singleton fixed
struct Z{U a=0,b=0,c=0;void add(Z x){W t=(W)a+x.a;a=(U)t;t=(W)b+x.b+(t>>64);b=(U)t;c+=x.c+(U)(t>>64);}void sub(Z x){U oa=a,ob=b;a-=x.a;U borrow=oa<x.a;b-=x.b+borrow;U borrow2=ob<x.b||(borrow&&ob==x.b);c-=x.c+borrow2;}};
Z mul(Z x,U y){W a=(W)x.a*y,b=(W)x.b*y+(a>>64);return{(U)a,(U)b,x.c*y+(U)(b>>64)};}
int a[N][N],tmpl[G][N],m[G],d[G],ex[G][2],startrow[G],owner[N];L ftab[8][4][S][S];
int main(int argc,char**argv){assert(argc==2);ifstream in(argv[1]);for(int i=0;i<N;i++){string s;assert(in>>s&&s.size()==N);for(int j=0;j<N;j++){assert(s[j]=='+'||s[j]=='-');a[i][j]=s[j]=='+'?1:-1;}}string s;assert(!(in>>s));fill(owner,owner+N,-1);int row=0;U total=1;for(int g=0;g<G;g++){m[g]=g<8?3:g<17?2:1;startrow[g]=row;for(int j=0;j<N;j++){tmpl[g][j]=a[row][j];bool diff=false;for(int i=1;i<m[g];i++)diff|=a[row+i][j]!=a[row][j];if(diff){assert(d[g]<2&&owner[j]<0);ex[g][d[g]++]=j;owner[j]=g;}}assert(d[g]==m[g]-1);if(g<8){for(int mask=0;mask<8;mask++){int t=__builtin_popcount((unsigned)mask);int delta[2]={};for(int i=0;i<3;i++)for(int j=0;j<2;j++)delta[j]+=(mask>>i&1?-1:1)*(a[row+i][ex[g][j]]-tmpl[g][ex[g][j]])/2;for(int x=-22;x<=22;x++)for(int y=-22;y<=22;y++)ftab[g][t][x+22][y+22]+=(L)(x+delta[0])*(y+delta[1]);}}if(g<18)total*=m[g]+1;row+=m[g];}assert(row==N&&d[18]==0);vector<int> singles;for(int j=0;j<N;j++)if(owner[j]<8&&owner[j]>=0){}else singles.push_back(j);assert(singles.size()==28);
 Z answer;U nonzero=0;auto beg=chrono::steady_clock::now();
 #pragma omp parallel
 {int tid=omp_get_thread_num(),nt=omp_get_num_threads();U lo=total*tid/nt,hi=total*(tid+1)/nt;int t[G]={},q[N]={};U x=lo;int parity=0;for(int g=0;g<18;g++){t[g]=x%(m[g]+1);x/=m[g]+1;parity^=t[g]&1;}for(int g=0;g<G;g++)for(int j=0;j<N;j++)q[j]+=(m[g]-2*t[g])*tmpl[g][j];for(int j=0;j<N;j++){assert(q[j]%2==0);q[j]/=2;}Z acc;U count=0;
 for(U st=lo;st<hi;st++){
  int neg=parity;U factors[40];int nf=0;bool zero=false;int p2=1; // fixing one sign gives factor 2
  for(int j:singles){int v=q[j],g=owner[j];if(g>=8&&g<17){v-=(1-t[g])*tmpl[g][j];}if(!v){zero=true;break;}neg^=v<0;factors[nf++]=abs(v);}
  if(!zero){for(int g=8;g<17;g++)p2+=t[g]==1;for(int g=0;g<8;g++){int x=q[ex[g][0]],y=q[ex[g][1]];assert(-22<=x&&x<=22&&-22<=y&&y<=22);L v=ftab[g][t[g]][x+22][y+22];if(!v){zero=true;break;}neg^=v<0;factors[nf++]=v<0?-v:v;}}
  if(!zero){count++;Z z{U(1)<<p2,0,0};U p=1;int bits=0;for(int i=0;i<nf;i++){U v=factors[i];int b=64-__builtin_clzll(v);if(bits+b>=63){z=mul(z,p);p=1;bits=0;}p*=v;bits+=b;}z=mul(z,p);if(neg)acc.sub(z);else acc.add(z);}
  for(int g=0;g<18;g++){int dt=t[g]==m[g]?-m[g]:1;t[g]+=dt;parity^=dt&1;for(int j=0;j<N;j++)q[j]-=dt*tmpl[g][j];if(dt==1)break;}
 }
 #pragma omp critical
 {answer.add(acc);nonzero+=count;cerr<<"thread="<<tid<<" interval="<<lo<<":"<<hi<<" nonzero="<<count<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-beg).count()<<"\n";}
 }
 cout<<"states="<<total<<" nonzero="<<nonzero<<" residue="<<answer.c<<":"<<answer.b<<":"<<answer.a<<"\n";if(answer.c==0&&answer.b==0&&answer.a==(U(1)<<39)){cout<<"EXACT permanent +549755813888 = 2^39\n";return 0;}if(answer.c==~U(0)&&answer.b==~U(0)&&answer.a==U(0)-(U(1)<<39)){cout<<"EXACT permanent -549755813888 = -2^39\n";return 0;}return 2;
}

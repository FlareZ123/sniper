#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;
int m=13,n=6,Q,N; U p; vector<int> lg,ex; vector<vector<uint64_t>> good; uint64_t countd[6]; vector<int> solution;
int mul(int a,int b){return a&&b?ex[lg[a]+lg[b]]:0;}
int inv(int a){return ex[N-lg[a]];}
int step(int a){return (a<<1)^((a>>(m-1))*p);}
int poly_mul(int a,int b){int c=0;for(;b;b>>=1,a=step(a))if(b&1)c^=a;return c;}
bool irreducible(U f){p=f;int x=2;for(int j=1;j<=m/2;j++){x=poly_mul(x,x);int a=p,b=x^2;while(b){int t=a;while(t&&__builtin_clz(t)<=__builtin_clz(b))t^=b<<(__builtin_clz(b)-__builtin_clz(t));a=b;b=t;}if(a!=1)return false;}return true;}
bool init(int f,const vector<int>& A){p=f;lg.assign(Q,-1);ex.resize(2*N+1);int x=1;for(int i=0;i<N;i++){if(lg[x]>=0)return false;lg[x]=i;ex[i]=ex[i+N]=x;x=step(x);}ex[2*N]=1;vector<char> bad(N,0);for(int a:A)if(a)for(int b:A)if(b)bad[(lg[a]-lg[b]+N)%N]=1;
 good.assign(Q,vector<uint64_t>((Q+63)/64));for(int b=1;b<Q;b++)for(int k=0;k<N;k++)if(!bad[k]){int z=ex[k+lg[b]];good[b][z>>6]|=1ull<<(z&63);}return true;}
inline bool isgood(int b,int a){return (good[b][a>>6]>>(a&63))&1;}
bool dfs(const vector<int>&B,const vector<int>&C,int d){countd[d]++; int bm=B.back();vector<char> in(Q);for(int x:C)in[x]=1;
 for(int x:C){if(x<=bm)continue;bool canon=true;for(int b:B)if((x^b)<x){canon=false;break;}if(!canon)continue;
  vector<int> D=B;for(int b:B)D.push_back(x^b);sort(D.begin(),D.end());
  if(d==4){solution=D;return true;}
  vector<int>E;for(int y:C){if(y<=D.back()||!in[y^x])continue;bool ok=true;for(int b:B){int c=x^b;for(int z:B){if(!isgood(c,y^z)){ok=false;break;}}if(!ok)break;}if(ok)E.push_back(y);} 
  if(!E.empty()&&dfs(D,E,d+1))return true;
 }
 return false;
}
int main(int argc,char**argv){if(argc>1)m=atoi(argv[1]);n=(m-1)/2;Q=1<<m;N=Q-1;int start=argc>2?strtol(argv[2],0,0):Q+1,end=argc>3?strtol(argv[3],0,0):2*Q;int mode=argc>4?atoi(argv[4]):0;int tests=0;for(int f=start;f<end;f+=2){if(!irreducible(f))continue;vector<int>A(1<<n);iota(A.begin(),A.end(),0);if(!init(f,A))continue;
 if(mode==0){auto minpoly=[&](int a){vector<int> c{1};int t=a;for(int i=0;i<m;i++){vector<int>d(c.size()+1);for(int j=0;j<(int)c.size();j++){d[j]^=mul(t,c[j]);d[j+1]^=c[j];}c=d;t=mul(t,t);}int z=0;for(int i=0;i<=m;i++){if(c[i]!=0&&c[i]!=1)abort();z|=c[i]<<i;}return z;};int a=2,b=a^1;int v[]={a,b,inv(a),inv(b),mul(a,inv(b)),mul(b,inv(a))};bool skip=false;for(int z:v)if(minpoly(z)<f){skip=true;break;}if(skip)continue;}
 vector<int>C;for(int y=2;y<Q;y++)if(isgood(1,y))C.push_back(y);memset(countd,0,sizeof countd);bool ok=dfs({0,1},C,1);tests++;cout<<"p="<<f<<" C="<<C.size()<<" counts=";for(int i=1;i<=5;i++)cout<<countd[i]<<",";cout<<" result="<<ok<<endl;if(ok){for(int z:solution)cout<<z<<",";cout<<endl;return 0;}}
 cerr<<"tested "<<tests<<"\n";
}

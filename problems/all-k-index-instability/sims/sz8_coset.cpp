#include "sz8.hpp"
#include <atomic>
#include <thread>
#include <mutex>
#include <map>
#include <set>
struct Cosets{
 const Sz8&g;vector<int>L,rep,idx;int d;
 Cosets(const Sz8&g,string mode):g(g),idx(g.n,-1){
  if(mode=="U"){for(int x:g.borel)if(g.orders[x]<=4)L.push_back(x);assert(L.size()==64);}
  else if(mode=="Z"){for(int x:g.borel)if(g.orders[x]<=2)L.push_back(x);assert(L.size()==8);}
  else{int n=stoi(mode),a=-1;for(int x=1;x<g.n;x++)if(g.orders[x]==n){a=x;break;}assert(a>=0);vector<int>C;int x=0;do{C.push_back(x);x=g.mul(x,a);}while(x);sort(C.begin(),C.end());for(int b=0;b<g.n;b++)if(binary_search(C.begin(),C.end(),g.mul(g.mul(g.iv[b],a),b)))L.push_back(b);assert(L.size()==(n==7?14:4*n));}
  for(int x=0;x<g.n;x++)if(idx[x]<0){int i=rep.size();rep.push_back(x);for(int l:L){int a=g.mul(l,x);assert(idx[a]==-1);idx[a]=i;}}
  d=rep.size();assert(d*L.size()==g.n);
 }
 vector<int>action(int x)const{vector<int>v;v.reserve(d);for(int r:rep)v.push_back(idx[g.mul(r,x)]);return v;}
};
int powmod(int a,int e,int p){int v=1;while(e){if(e&1)v=(long long)v*a%p;a=(long long)a*a%p;e>>=1;}return v;}
vector<vector<int>> kernel2(const vector<int>&x,const vector<int>&y){int d=x.size(),w=(d+63)/64;vector<vector<uint64_t>>a(d,vector<uint64_t>(w));for(int i=0;i<d;i++)for(int j:{i,x[i],y[i]})a[i][j/64]^=1ULL<<(j%64);int r=0;vector<int>piv,fre;
 for(int j=0;j<d;j++){int k=r;while(k<d&&!(a[k][j/64]>>(j%64)&1))k++;if(k==d){fre.push_back(j);continue;}swap(a[k],a[r]);for(int i=r+1;i<d;i++)if(a[i][j/64]>>(j%64)&1){for(int l=j/64;l<w;l++)a[i][l]^=a[r][l];}piv.push_back(j);r++;}
 vector<vector<int>>ret;for(int j:fre){vector<uint64_t>v(w);v[j/64]=1ULL<<(j%64);for(int i=r-1;i>=0;i--){int s=0;for(int k=piv[i]/64;k<w;k++)s^=__builtin_parityll(a[i][k]&v[k]);if(s)v[piv[i]/64]|=1ULL<<(piv[i]%64);}vector<int>u(d);for(int i=0;i<d;i++)u[i]=v[i/64]>>(i%64)&1;ret.push_back(u);}return ret;}
vector<vector<int>> kernel(const vector<int>&x,const vector<int>&y,int p){if(p==2)return kernel2(x,y);int d=x.size();vector<vector<uint16_t>>a(d,vector<uint16_t>(d));for(int i=0;i<d;i++)for(int j:{i,x[i],y[i]})a[i][j]=(a[i][j]+1)%p;int r=0;vector<int>piv,fre;vector<int>inv(p);for(int i=1;i<p;i++)inv[i]=powmod(i,p-2,p);vector<int>mul(p*p);for(int i=0;i<p;i++)for(int j=0;j<p;j++)mul[i*p+j]=i*j%p;
 for(int j=0;j<d;j++){int k=r;while(k<d&&!a[k][j])k++;if(k==d){fre.push_back(j);continue;}swap(a[k],a[r]);auto*row=mul.data()+inv[a[r][j]]*p;for(int l=j;l<d;l++)a[r][l]=row[a[r][l]];vector<int>nz;for(int l=j+1;l<d;l++)if(a[r][l])nz.push_back(l);
 for(int i=r+1;i<d;i++)if(a[i][j]){auto*row=mul.data()+(p-a[i][j])*p;a[i][j]=0;for(int l:nz){int v=a[i][l]+row[a[r][l]];a[i][l]=v>=p?v-p:v;}}piv.push_back(j);r++;}
 vector<vector<int>>ret;for(int j:fre){vector<int>v(d);v[j]=1;for(int i=r-1;i>=0;i--){long long s=0;for(int k=piv[i]+1;k<d;k++)s+=(long long)a[i][k]*v[k];v[piv[i]]=(p-s%p)%p;}ret.push_back(v);}return ret;}
struct Row{int j,x,y;vector<int>z;};
int main(int argc,char**argv){Sz8 g;string mode=argc>1?argv[1]:"U";Cosets c(g,mode);cerr<<"subgroup "<<c.L.size()<<" degree "<<c.d<<'\n';vector<int>pr;for(int i=2;i<argc;i++)pr.push_back(atoi(argv[i]));if(pr.empty())pr={2,3,5,7,11,13,17,19,23,29,31};vector<Row>rows;int j,x,y,n;while(cin>>j>>x>>y>>n){Row a{j,x,y,{}};for(int i=0;i<n;i++){int z;cin>>z;a.z.push_back(z);}rows.push_back(a);}atomic<int>next(0),kill(0),done(0),remain(0);mutex m;vector<thread>th;for(int k=0;k<4;k++)th.emplace_back([&]{for(;;){int i=next++;if(i>=(int)rows.size())break;Row a=rows[i];auto ax=c.action(a.x),ay=c.action(a.y);vector<vector<int>>az;for(int z:a.z)az.push_back(c.action(z));vector<int>alive(a.z.size(),1);int ns=a.z.size();for(int p:pr){if(!ns)break;auto K=kernel(ax,ay,p);for(auto&v:K){int goal=(long long)c.L.size()*accumulate(v.begin(),v.end(),0LL)%p;for(int k=0;k<(int)a.z.size();k++)if(alive[k])for(int j=0;j<c.d;j++)if((v[j]+v[az[k][j]])%p!=goal){alive[k]=0;ns--;kill++;break;}}}if(ns){lock_guard<mutex>L(m);cout<<a.j<<' '<<a.x<<' '<<a.y<<' '<<ns;for(int k=0;k<(int)a.z.size();k++)if(alive[k])cout<<' '<<a.z[k];cout<<endl;remain+=ns;}int d=++done;if(d%20==0){lock_guard<mutex>L(m);cerr<<"done "<<d<<" killed "<<kill<<" remain "<<remain<<'\n';}}});for(auto&t:th)t.join();cerr<<"END done "<<done<<" killed "<<kill<<" remain "<<remain<<'\n';}

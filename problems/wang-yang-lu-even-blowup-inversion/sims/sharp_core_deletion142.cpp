// A58 base algorithm with extra deletion constraints, A142.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
#include <chrono>
using namespace std;using U=uint32_t;using P=array<unsigned char,17>;
struct Basis{U v[17]={},u[17]={};int r=0;void add(U x,U y){while(x){int h=31-__builtin_clz(x);if(v[h]){x^=v[h];y^=u[h];}else{v[h]=x;u[h]=y;r++;return;}}}int solve(U x){U y=0;while(x){int h=31-__builtin_clz(x);if(!v[h])return -1;x^=v[h];y^=u[h];}return y;}U reduce(U x){for(int h=16;h>=0;h--)if((x>>h&1)&&v[h])x^=v[h];return x;}};
struct I{int a,b;U v;int z;};
struct Cover {int n,D,sz;U z[4],dual[4],freeMask;Basis Z;vector<vector<unsigned char>> f,must;int cnt[16]={};long long states=0;bool complete=false;int full=0;vector<int> qmap;vector<int> du[16],dz[16];vector<vector<unsigned char>> seen[16];
 Cover(int n0,array<U,4> zz):n(n0){assert(n>=4&&n<=17);copy(zz.begin(),zz.end(),z);for(int i=0;i<4;i++)Z.add(z[i],1<<i);assert(Z.r==4);D=n-4;sz=1<<D;freeMask=0;for(int i=0;i<n;i++)if(!Z.v[i])freeMask|=1u<<i;qmap.resize(1<<n);for(U x=0;x<(1u<<n);x++){U y=Z.reduce(x);int a=0,b=0;for(int j=0;j<n;j++)if(freeMask>>j&1){a|=((y>>j)&1)<<b;b++;}qmap[x]=a;}for(int i=0;i<4;i++){dual[i]=0;for(U x=0;x<(1u<<n);x++){int a=0;for(int j=0;j<4;j++)a|=__builtin_parity(x&z[j])<<j;if(a==(1<<i)){dual[i]=x;break;}}assert(dual[i]);}f.resize(16,vector<unsigned char>(sz));must=f;prepDel();}
 void prepDel(){
   U lvec[16]={};for(int c=1;c<16;c++)lvec[c]=lvec[c&(c-1)]^z[__builtin_ctz(c)];
   vector<vector<unsigned char>> a(16,vector<unsigned char>(sz));
   for(U S=0;S<(1u<<n);S++){
     int h=__builtin_popcount(S);if(h>9)continue;int m=0,cnt=1;for(int c=1;c<16;c++)if(!(lvec[c]&~S)){cnt++;m|=1<<c;}int d=__builtin_ctz((unsigned)cnt);assert((1<<d)==cnt);if(h>2*d+1)continue;assert(h>=2*d);
     int hit=0;for(int l=1;l<16;l++){bool ort=true;for(int c=1;c<16;c++)if((m>>c&1)&&__builtin_parity(l&c)){ort=false;break;}if(ort)hit|=1<<l;}
     if(!hit)continue;
     for(U w=S;;w=(w-1)&S){int q=qmap[w];if(q)for(int l=1;l<16;l++)if(hit>>l&1)a[l][q]|=(h==2*d?3:1);if(!w)break;}
   }
   for(int l=1;l<16;l++){a[l][0]=3;for(int j=0;j<sz;j++){if(a[l][j]==3)du[l].push_back(j);else if(a[l][j]==1)dz[l].push_back(j);}seen[l].resize(2,vector<unsigned char>(sz));}
 }
 bool add(int l,int x){if(!f[l][x]){f[l][x]=1;cnt[l]++;if(cnt[l]==sz){complete=true;full=l;return true;}}return false;}
 bool require(int l,int x,int bit){must[l][x]|=bit;return must[l][x]==3&&add(l,x);}
 bool step(P p,vector<I>& ints,U diag=0){states++;U a[17]={},early=0;for(int i=0;i<n;i++){int v=p[i];U x=(early^((1u<<v)-1))&~(1u<<v);a[v]=x|((diag>>v&1)<<v);early|=1u<<v;}
 int x[16]={},norm[16]={};for(int l=1;l<16;l<<=1){int k=__builtin_ctz(l);U v=0;for(U t=dual[k];t;t&=t-1)v^=a[__builtin_ctz(t)];x[l]=qmap[v];norm[l]=__builtin_parity(dual[k]&diag);}
 for(int l=1;l<16;l++){x[l]=x[l&-l]^x[l^(l&-l)];norm[l]=norm[l&-l]^norm[l^(l&-l)];}
 int hit=0,nv=0;int vals[154];for(int i=0;i<n;i++){U w=0;for(int j=i+1;j<=n;j++){w^=1u<<p[j-1];int q=qmap[w];if(!q){int c=Z.solve(w);assert(c>0);for(int l=1;l<16;l++)if(__builtin_parity(l&c))hit|=1<<l;}else vals[nv++]=q;}}
 for(int l=1;l<16;l++){
   if(!seen[l][norm[l]][x[l]]){seen[l][norm[l]][x[l]]=1;for(int w:du[l])if(add(l,x[l]^w))return true;for(int i=0;i<n;i++)if(add(l,x[l]^qmap[1u<<i]))return true;for(int w:dz[l])if(require(l,x[l]^w,1<<(norm[l]^1)))return true;}
   if(hit>>l&1){for(int i=0;i<nv;i++)if(add(l,x[l]^vals[i]))return true;}
   else{int bit=1<<norm[l];for(int i=0;i<nv;i++)if(require(l,x[l]^vals[i],bit))return true;}
 }
 return false;
 }
};
struct AllOrders {
 Cover& c;int n;array<int,4> piv{},pi{};vector<int> non;int typ[17]={};int diag=0;int pp[4]={};int cross[17][5]={};unsigned char comp[17][17][5]={};bool bef[17][17][5]={};int ass[17];long long nodes=0,sols=0,cap;bool stopped=false;
 AllOrders(Cover&c,long long cap):c(c),n(c.n),cap(cap){
  Basis B;int m=0;for(int i=0;i<n;i++){int a=0;for(int j=0;j<4;j++)a|=((c.z[j]>>i)&1)<<j;if(B.solve(a)<0){B.add(a,1<<m);piv[m++]=i;}else non.push_back(i);if(m==4){for(int k=i+1;k<n;k++)non.push_back(k);break;}}
  assert(m==4);for(int i=0;i<n;i++){int a=0;for(int j=0;j<4;j++)a|=((c.z[j]>>i)&1)<<j;typ[i]=B.solve(a);assert(typ[i]>=0);}iota(pi.begin(),pi.end(),0);
 }
 bool calc(int i,int j,int gi,int gj){int x=__builtin_parity(typ[i]&cross[j][gj])^__builtin_parity(typ[j]&cross[i][gi]);int v=0;for(int k=0;k<4;k++)if(typ[i]>>k&1)v^=pp[k];x^=__builtin_parity(v&typ[j]);return (i<j)^x;}
 bool prepare(){int pos[4];for(int i=0;i<4;i++)pos[pi[i]]=i;for(int i=0;i<4;i++){pp[i]=((diag>>i)&1)<<i;for(int j=0;j<4;j++)if(i!=j&&((piv[i]<piv[j])^(pos[i]<pos[j])))pp[i]|=1<<j;}
  for(int i:non)for(int g=0;g<=4;g++){cross[i][g]=0;for(int k=0;k<4;k++)if((i<piv[k])^(g<=pos[k]))cross[i][g]|=1<<k;}
  for(int i:non)for(int j:non)if(i!=j)for(int g=0;g<=4;g++){comp[i][j][g]=0;for(int h=0;h<=4;h++){bool b=calc(i,j,g,h);if(g==h||b==(g<h))comp[i][j][g]|=1<<h;if(g==h)bef[i][j][g]=b;}}
  return true;}
 void emit(){sols++;P p{};int at=0;for(int g=0;g<=4;g++){vector<pair<int,int>> vv;for(int i:non)if(ass[i]==g){int d=0;for(int j:non)if(i!=j&&ass[j]==g&&bef[j][i][g])d++;vv.push_back({d,i});}sort(vv.begin(),vv.end());for(int j=0;j<(int)vv.size();j++){assert(vv[j].first==j);p[at++]=vv[j].second;}if(g<4)p[at++]=piv[pi[g]];}assert(at==n);U d=0;for(int i=0;i<n;i++)if(__builtin_parity(typ[i]&diag))d|=1u<<i;vector<I> ints;if(c.step(p,ints,d)||sols>=cap)stopped=true;}
 void dfs(array<unsigned char,17> dom,int remaining){if(stopped)return;nodes++;if(!remaining){emit();return;}int i=-1,mi=6;for(int j:non)if(remaining>>j&1){int k=__builtin_popcount((unsigned)dom[j]);if(!k)return;if(k<mi){mi=k;i=j;}}assert(i>=0);int rem=remaining^(1<<i);for(int g=0;g<=4;g++)if(dom[i]>>g&1){bool ok=true;
 for(int j:non)if(ass[j]==g)for(int k:non)if(k>j&&ass[k]==g){bool a=bef[i][j][g],b=bef[j][k][g],z=bef[i][k][g];if(a==b&&a!=z)ok=false;}if(!ok)continue;
 auto d=dom;for(int j:non)if(rem>>j&1){d[j]&=comp[i][j][g];if(!d[j]){ok=false;break;}
 if(d[j]>>g&1)for(int k:non)if(ass[k]==g){bool a=bef[i][k][g],b=bef[k][j][g],z=bef[i][j][g];if(a==b&&a!=z){d[j]&=~(1<<g);break;}}if(!d[j]){ok=false;break;}}
 if(ok){ass[i]=g;dfs(d,rem);ass[i]=-1;}if(stopped)return;}}
 void run(){int rem=0;for(int i:non)rem|=1<<i;do{for(diag=0;diag<16;diag++){prepare();array<unsigned char,17> dom;dom.fill(31);fill(ass,ass+17,-1);dfs(dom,rem);if(stopped)return;}}while(next_permutation(pi.begin(),pi.end()));}
};

extern "C" {void* ccadical_init();void ccadical_release(void*);void ccadical_add(void*,int);int ccadical_solve(void*);int ccadical_val(void*,int);void ccadical_set_option(void*,const char*,int);void ccadical_set_terminate(void*,void*,int(*)(void*));}
struct SAT{void*s;int N=0;vector<vector<int>> saved;bool save=false;SAT(){s=ccadical_init();ccadical_set_option(s,"quiet",1);}~SAT(){ccadical_release(s);}int var(){return ++N;}void clause(vector<int> a){if(save)saved.push_back(a);for(int x:a)ccadical_add(s,x);ccadical_add(s,0);}int xor_(int x,int y){int z=var();clause({-x,-y,-z});clause({x,y,-z});clause({-x,y,z});clause({x,-y,z});return z;}};
int terminate(void*p){auto* t=(chrono::steady_clock::time_point*)p;return chrono::steady_clock::now()>*t;}
int avoid(Cover&c,int seconds,vector<int>& U,const string& cnf=""){SAT s;s.save=!cnf.empty();int Y[16][17]={},dg[16]={};for(int l=1;l<16;l<<=1){for(int j=0;j<c.D;j++)Y[l][j]=s.var();dg[l]=s.var();}for(int l=1;l<16;l++){int a=l&-l,b=l^a;if(b){for(int j=0;j<c.D;j++)Y[l][j]=s.xor_(Y[a][j],Y[b][j]);dg[l]=s.xor_(dg[a],dg[b]);}}
 for(int l=1;l<16;l++)for(int x=0;x<c.sz;x++){if(!c.f[l][x]&&!c.must[l][x])continue;vector<int> v;for(int j=0;j<c.D;j++)v.push_back(x>>j&1?-Y[l][j]:Y[l][j]);if(!c.f[l][x]&&c.must[l][x]!=3)v.push_back(c.must[l][x]==1?-dg[l]:dg[l]);s.clause(v);}
 if(s.save){ofstream f(cnf);f<<"p cnf "<<s.N<<" "<<s.saved.size()<<"\n";for(auto&v:s.saved){for(int x:v)f<<x<<" ";f<<"0\n";}}
 auto t=chrono::steady_clock::now()+chrono::seconds(seconds);ccadical_set_terminate(s.s,&t,terminate);int r=ccadical_solve(s.s);if(r==10){for(int l=1;l<16;l<<=1){int v=0;for(int j=0;j<c.D;j++)if(ccadical_val(s.s,Y[l][j])>0)v|=1<<j;U.push_back(v);}int d=0;for(int l=1;l<16;l<<=1)if(ccadical_val(s.s,dg[l])>0)d|=l;U.push_back(d);}return r;}
int main(int argc,char**argv){string file=argc>1?argv[1]:"shapes16.txt";int start=argc>2?atoi(argv[2]):0,inc=argc>3?atoi(argv[3]):1,limit=argc>4?atoi(argv[4]):999999,secs=argc>5?atoi(argv[5]):10;long long cap=argc>6?atoll(argv[6]):10000000;assert(inc>0&&cap>0);ifstream f(file);assert(f);int id,t;string lens,rows;while(f>>id>>t>>lens>>rows){if(id<start||id>=limit||(id-start)%inc)continue;int n=rows.size();array<U,4> z{};for(int i=0;i<n;i++){int x=rows[i]<='9'?rows[i]-'0':rows[i]-'a'+10;for(int k=0;k<4;k++)if(x>>k&1)z[k]|=1u<<i;}
 auto tm=chrono::steady_clock::now();Cover c(n,z);AllOrders ao(c,cap);ao.run();vector<int> u;int r=c.complete?20:avoid(c,secs,u,argc>7?string(argv[7])+to_string(id)+".cnf":"");double dt=chrono::duration<double>(chrono::steady_clock::now()-tm).count();cout<<id<<" "<<r<<" states="<<c.states<<" full="<<c.full<<" stopped="<<ao.stopped<<" secs="<<dt<<" U=";for(int x:u)cout<<x<<",";cout<<" counts=";for(int k=1;k<16;k++)cout<<c.cnt[k]<<",";cout<<"\n";cout.flush();}}

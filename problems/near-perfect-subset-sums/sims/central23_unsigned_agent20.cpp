// Independent unsigned central r=23 classification, Agent20.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using V=vector<int>;using LL=long long;using M=vector<V>;using ML=vector<vector<LL>>;
constexpr int r=23,m=46;constexpr LL N=8233430727600LL;
int md(LL x,int p){int z=int(x%p);return z<0?z+p:z;}
int power(int x,int a,int p){int s=1;for(;a;a/=2,x=x*x%p)if(a&1)s=s*x%p;return s;}
bool prime(int p){if(p<2)return false;for(int a=2;a*a<=p;++a)if(p%a==0)return false;return true;}
int root(int p,int d){assert(prime(p)&&p>r&&(p-1)%d==0);for(int x=2;x<p;++x){if(power(x,d,p)!=1)continue;bool good=true;for(int k=1;k<d;++k)if(d%k==0&&power(x,k,p)==1)good=false;if(good)return x;}assert(false);return 0;}
struct Test {
    int p,d,w; M powtab;V inv;
    Test(int p,int d):p(p),d(d),w(root(p,d)),powtab(r+1,V(d)),inv(r+1){
        for(int j=1;j<=r;++j){inv[j]=power(j,p-2,p);for(int x=0;x<d;++x)powtab[j][x]=power(w,j*x,p);}
    }
    bool operator()(const V& n)const {
        int P[r+1]={},E[r+1]={1};
        for(int j=1;j<=r;++j){int a=0;for(int x=0;x<d;++x)a+=n[x]*powtab[j][x];P[j]=a%p;}
        for(int k=1;k<=r;++k){int a=0;for(int j=1;j<=k;++j)a+=(j&1?1:-1)*P[j]*E[k-j];E[k]=md(LL(a)*inv[k],p);}
        return E[r]==0;
    }
};
ML dp(const V& n){int d=n.size();ML f(r+1,vector<LL>(d));f[0][0]=1;int a=0;
    for(int x=0;x<d;++x)for(int j=0;j<n[x];++j){++a;for(int k=min(a,r);k>0;--k)for(int y=0;y<d;++y)f[k][y]+=f[k-1][(y-x+d)%d];}
    return f;
}
bool uniform(const V& n){int d=n.size();auto f=dp(n);assert(accumulate(f[r].begin(),f[r].end(),0LL)==N);return all_of(f[r].begin(),f[r].end(),[&](LL x){return x==N/d;});}
ML incidence(const V& n){int d=n.size();auto f=dp(n);ML D(d,vector<LL>(d));for(int x=0;x<d;++x)if(n[x]){
  vector<LL> e=f[0];for(int k=1;k<r;++k){vector<LL> a(d);for(int y=0;y<d;++y)a[y]=f[k][y]-e[(y-x+d)%d];e.swap(a);}for(int y=0;y<d;++y)D[y][x]=e[(y-x+d)%d];}
  return D;
}
void compsRec(int i,int rem,const V& cap,V& x,const function<void(const V&)>& emit){
  if(i==int(cap.size())){if(rem==0)emit(x);return;}
  int rest=accumulate(cap.begin()+i+1,cap.end(),0);
  for(int z=max(0,rem-rest);z<=min(cap[i],rem);++z){x[i]=z;compsRec(i+1,rem-z,cap,x,emit);}
}
vector<V> comps(int n,const V& cap){vector<V> out;V x(cap.size());compsRec(0,n,cap,x,[&](const V& v){out.push_back(v);});return out;}
struct Sieve {vector<Test> tests;vector<LL> count;vector<V> out;
  Sieve(int d,initializer_list<int> ps){for(int p:ps)tests.emplace_back(p,d);count.resize(tests.size()+2);}
  void put(const V& n){++count[0];for(size_t i=0;i<tests.size();++i){if(!tests[i](n))return;++count[i+1];}if(uniform(n)){++count.back();out.push_back(n);}}
  void print(const char* label){cout<<label<<": ";for(LL x:count)cout<<x<<' ';cout<<'\n';for(auto& n:out){for(int x:n)cout<<x<<' ';cout<<'\n';}cout.flush();}
};
V crt(const M& rows,int p,int q){V n(p*q);for(int x=0;x<p*q;++x)n[x]=rows[x%p][x%q];return n;}
M reduce(M a,int p){int k=0,n=a[0].size()-1;for(int j=0;j<n;++j){int i=k;while(i<int(a.size())&&!a[i][j])++i;if(i==int(a.size()))continue;swap(a[k],a[i]);int u=power(a[k][j],p-2,p);for(int& x:a[k])x=x*u%p;for(i=0;i<int(a.size());++i)if(i!=k&&a[i][j]){int c=a[i][j];for(int t=j;t<=n;++t)a[i][t]=md(a[i][t]-c*a[k][t],p);}++k;}for(int i=k;i<int(a.size());++i)assert(a[i][n]==0);a.resize(k);return a;}
struct Entry {V cells; array<int,10> sig;};
int key(const array<int,10>& a){int z=0;for(int j=0;j<10;++j)z=z*(j<6?3:5)+a[j];return z;}
V regular(){V n(45,1);n[0]=2;return n;}
V exceptional(){auto n=regular();for(int x:{3,6,12,24})n[x]=0;for(int x:{21,33,39,42})n[x]=2;return n;}
bool orbit(const V& a,const V& b){for(int u=1;u<45;++u)if(gcd(u,45)==1){bool eq=true;for(int x=0;x<45;++x)eq&=a[x]==b[x*u%45];if(eq)return true;}return false;}
void lift45(const V& n15){
 V n9(9,5);n9[0]=6;
 auto D15=incidence(n15),D9=incidence(n9);M a(15,V(16)),b(9,V(10));
 for(int y=0;y<15;++y){LL rhs=N/45*(3*(y%3)+9);for(int i=0;i<15;++i){a[y][i]=md(D15[y][i],3);rhs-=D15[y][i]*n15[i]*(i%3);}int z=md(rhs,9);assert(z%3==0);a[y][15]=z/3;}
 for(int y=0;y<9;++y)for(int x=0;x<9;++x)b[y][x]=md(D9[y][x],5);
 a=reduce(a,3);b=reduce(b,5);assert(a.size()==6&&b.size()==4);
 array<int,10> target{};for(int j=0;j<6;++j)target[j]=a[j][15];for(int j=0;j<4;++j)target[j+6]=b[j][9];
 vector<Entry> G[3];
 for(int z=0;z<3;++z){V cap(5);for(int c=0;c<5;++c)for(int i=0;i<15;++i)if(i%3==z&&i%5==c)cap[c]=n15[i];for(auto& u:comps(5,cap)){V rest(5);for(int c=0;c<5;++c)rest[c]=cap[c]-u[c];for(auto& v:comps(5,rest)){V cells(15);for(int c=0;c<5;++c){cells[c]=rest[c]-v[c];cells[5+c]=u[c];cells[10+c]=v[c];}assert(accumulate(cells.begin(),cells.begin()+5,0)==n9[z]);array<int,10> sig{};for(int t=0;t<3;++t)for(int c=0;c<5;++c){int i=0;while(i%3!=z||i%5!=c)++i;int v0=cells[5*t+c];for(int j=0;j<6;++j)sig[j]=(sig[j]+a[j][i]*t*v0)%3;for(int j=0;j<4;++j)sig[j+6]=(sig[j+6]+b[j][z+3*t]*c*v0)%5;}G[z].push_back({cells,sig});}}}
 cout<<"C45 groups "<<G[0].size()<<" "<<G[1].size()<<" "<<G[2].size()<<"\n";
 unordered_map<int,vector<int>> idx;for(int i=0;i<int(G[2].size());++i)idx[key(G[2][i].sig)].push_back(i);
 Sieve s(45,{181,271,541});for(auto& g:G[0])for(auto& h:G[1]){array<int,10> q;for(int j=0;j<10;++j)q[j]=md(target[j]-g.sig[j]-h.sig[j],j<6?3:5);auto it=idx.find(key(q));if(it==idx.end())continue;for(int i:it->second){const V* z[]={&g.cells,&h.cells,&G[2][i].cells};V n(45);for(int x=0;x<45;++x)n[x]=(*z[x%3])[(x%9)/3*5+x%5];s.put(n);}}
 s.print("C45");for(auto& n:s.out)assert(n==regular()||orbit(n,exceptional()));
 if(n15==V({4,3,3,3,3,3,3,3,3,3,3,3,3,3,3}))assert(s.out.size()==3);else assert(s.out.empty());
}
int main(){
  Sieve s5(5,{101,181});for(auto& a:comps(m,V(5,m)))s5.put(a);s5.print("C5");for(auto& n:s5.out){assert(count(n.begin(),n.end(),10)==1&&count(n.begin(),n.end(),9)==4);}
  assert(s5.out.size()==5);
  Sieve s9(9,{109,127,163});auto A=comps(16,V(3,16)),B=comps(15,V(3,15));
  for(auto& a:A)for(auto& b:B)for(auto& c:B){V n(9);for(int j=0;j<3;++j){n[3*j]=a[j];n[3*j+1]=b[j];n[3*j+2]=c[j];}s9.put(n);}
  s9.print("C9");assert(s9.out.size()==3);for(auto& n:s9.out){assert(count(n.begin(),n.end(),6)==1&&count(n.begin(),n.end(),5)==8&&(find(n.begin(),n.end(),6)-n.begin())%3==0);}
  V cap={10,9,9,9,9};Sieve s15(15,{31,61,151});
  for(auto& a:comps(15,cap)){V rest(5);for(int c=0;c<5;++c)rest[c]=cap[c]-a[c];for(auto& b:comps(15,rest)){V row0(5);for(int c=0;c<5;++c)row0[c]=rest[c]-b[c];s15.put(crt({row0,a,b},3,5));}}
  s15.print("C15");assert(s15.out.size()==3);for(auto& n:s15.out)lift45(n);
}

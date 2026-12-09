// Exact degree-five trace-quotient dual minimum-support orbit census.
// Supports are plane intersections (see Agent36's proof). This independent
// implementation classifies collinear triples and verifies the quintic reduction.
// Usage: g++ -O3 -std=c++17 ... -o census; ./census 3 4 5 7 8 9
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using u64=uint64_t;
int ipow(int a,int b){int x=1;while(b--)x*=a;return x;}
vector<int> digits(int a,int q,int n){vector<int> v(n);for(int&i:v){i=a%q;a/=q;}return v;}
int enc(const vector<int>&v,int q){int a=0;for(int i=(int)v.size()-1;i>=0;i--)a=a*q+v[i];return a;}
vector<int> rempoly(vector<int>a,const vector<int>&b,const vector<vector<int>>&add,const vector<vector<int>>&mul,const vector<int>&neg){while(!a.empty()&&!a.back())a.pop_back();while(a.size()>=b.size()){int k=(int)a.size()-(int)b.size(),c=a.back();for(int j=0;j<(int)b.size();j++)a[j+k]=add[a[j+k]][neg[mul[c][b[j]]]];while(!a.empty()&&!a.back())a.pop_back();}return a;}
struct Base {
 int q,p,r; vector<int> mod,inv,neg; vector<vector<int>> A,M;
 Base(int q):q(q){p=2;while(q%p)p++;r=0;int t=q;while(t%p==0)t/=p,r++;assert(t==1);for(int d=2;d*d<=p;d++)assert(p%d);
  vector<vector<int>> a(p,vector<int>(p)),m=a;vector<int> n(p);for(int i=0;i<p;i++){n[i]=(p-i)%p;for(int j=0;j<p;j++)a[i][j]=(i+j)%p,m[i][j]=i*j%p;}
  for(int k=1;k<q;k++){auto f=digits(k,p,r);f.push_back(1);if(!f[0])continue;bool ok=1;for(int d=1;d<=r/2&&ok;d++)for(int j=0;j<ipow(p,d);j++){auto g=digits(j,p,d);g.push_back(1);if(rempoly(f,g,a,m,n).empty()){ok=0;break;}}if(ok){mod=f;break;}}assert(!mod.empty());
  A.assign(q,vector<int>(q));M=A;neg.resize(q);inv.resize(q);
  for(int i=0;i<q;i++)for(int j=0;j<q;j++){auto u=digits(i,p,r),v=digits(j,p,r);vector<int>w(r);for(int k=0;k<r;k++)w[k]=(u[k]+v[k])%p;A[i][j]=enc(w,p);vector<int>x(2*r-1);for(int k=0;k<r;k++)for(int l=0;l<r;l++)x[k+l]=(x[k+l]+u[k]*v[l])%p;for(int k=2*r-2;k>=r;k--)for(int l=0;l<r;l++)x[k-r+l]=(x[k-r+l]+p-x[k]*mod[l]%p)%p;x.resize(r);M[i][j]=enc(x,p);if(!A[i][j])neg[i]=j;if(M[i][j]==1)inv[i]=j;}
 }
 int sub(int a,int b)const{return A[a][neg[b]];}
};
using V=array<int,5>;
struct Ext{
 Base F;int q,Q,N;vector<int>mod,log,exp,normal;vector<V>vec;vector<int>prime;
 Ext(int q):F(q),q(q),Q(ipow(q,5)),N((Q-1)/(q-1)){
  // Degree-five irreducibility iff no monic factor of degree 1 or 2.
  for(int k=1;k<Q;k++){auto f=digits(k,q,5);f.push_back(1);if(!f[0])continue;bool ok=1;for(int d=1;d<=2&&ok;d++)for(int j=0;j<ipow(q,d);j++){auto g=digits(j,q,d);g.push_back(1);if(rempoly(f,g,F.A,F.M,F.neg).empty()){ok=0;break;}}if(ok){mod=f;break;}}assert(!mod.empty());
  vec.resize(Q);for(int i=0;i<Q;i++){int a=i;for(auto&j:vec[i])j=a%q,a/=q;}
  int t=Q-1;for(int d=2;d*d<=t;d++)if(t%d==0){prime.push_back(d);while(t%d==0)t/=d;}if(t>1)prime.push_back(t);
  int g=2;for(;g<Q;g++){bool ok=1;for(int p:prime)if(powraw(g,(Q-1)/p)==1){ok=0;break;}if(ok)break;}assert(g<Q);
  exp.resize(2*(Q-1));log.assign(Q,-1);int v=1;for(int i=0;i<Q-1;i++){assert(log[v]==-1);log[v]=i;exp[i]=exp[i+Q-1]=v;v=mulraw(v,g);}assert(v==1);
  normal.resize(Q);for(int x=1;x<Q;x++){int s=0;for(int j:vec[x])if(j){s=F.inv[j];break;}normal[x]=mul(x,s);}
  cerr<<"field q="<<q<<" Q="<<Q<<" modulus";for(int x:mod)cerr<<" "<<x;cerr<<" generator="<<g<<"\n";
 }
 int encode(const V&v)const{int x=0;for(int j=4;j>=0;j--)x=x*q+v[j];return x;}
 int add(int a,int b)const{V v;for(int i=0;i<5;i++)v[i]=F.A[vec[a][i]][vec[b][i]];return encode(v);}
 int mulraw(int a,int b)const{array<int,9>v{};for(int i=0;i<5;i++)for(int j=0;j<5;j++)v[i+j]=F.A[v[i+j]][F.M[vec[a][i]][vec[b][j]]];for(int i=8;i>=5;i--)for(int j=0;j<5;j++)v[i-5+j]=F.sub(v[i-5+j],F.M[v[i]][mod[j]]);V w;copy(v.begin(),v.begin()+5,w.begin());return encode(w);}
 int powraw(int a,int k)const{int b=1;while(k){if(k&1)b=mulraw(a,b);a=mulraw(a,a);k>>=1;}return b;}
 int mul(int a,int b)const{return (a&&b)?exp[log[a]+log[b]]:0;}
 int inv(int a)const{assert(a);return exp[Q-1-log[a]];}
 int divi(int a,int b)const{return mul(a,inv(b));}
 // Canonical 3-space key, 3x5 RREF encoded as a base-q integer; zero iff dependent.
 u64 plane3(int x,int y,int z)const{array<V,3> m={vec[x],vec[y],vec[z]};int r=0;for(int j=0;j<5&&r<3;j++){int t=r;while(t<3&&!m[t][j])t++;if(t==3)continue;swap(m[t],m[r]);int a=F.inv[m[r][j]];for(int k=j;k<5;k++)m[r][k]=F.M[m[r][k]][a];for(int i=0;i<3;i++)if(i!=r){int b=m[i][j];if(b)for(int k=j;k<5;k++)m[i][k]=F.sub(m[i][k],F.M[b][m[r][k]]);}r++;}if(r<3)return 0;u64 key=0;for(auto row:m)for(int a:row)key=key*q+a;return key;}
 bool inplane(int x,u64 key)const{array<V,3> m;for(int i=2;i>=0;i--)for(int j=4;j>=0;j--)m[i][j]=key%q,key/=q;V v=vec[x];for(int i=0;i<3;i++){int j=0;while(!m[i][j])j++;int a=v[j];if(a)for(int k=j;k<5;k++)v[k]=F.sub(v[k],F.M[a][m[i][k]]);}return all_of(v.begin(),v.end(),[](int a){return a==0;});}
 // PGL(2,q) transforms of degree-five z; canonical matrices by normalizing
 // the denominator row to (1,b) or (0,1), and choose arbitrary independent numerator.
 vector<int> orbit(int z)const{vector<int>out;for(int c=0;c<=q;c++){int C=c==q?0:1,D=c==q?1:c;int den=add(mul(C,z),D);for(int A=0;A<q;A++)for(int B=0;B<q;B++)if(F.sub(F.M[A][D],F.M[B][C]))out.push_back(divi(add(mul(A,z),B),den));}sort(out.begin(),out.end());assert(adjacent_find(out.begin(),out.end())==out.end());assert(out.size()==(size_t)q*(q*q-1));return out;}
};
using C3=array<int,3>;
int det3(const Base&F,C3 a,C3 b,C3 c){int v=0;for(int i=0;i<3;i++){int j=(i+1)%3,k=(i+2)%3;v=F.A[v][F.M[a[i]][F.sub(F.M[b[j]][c[k]],F.M[b[k]][c[j]])]];}return v;}
int conicrank(const Base&F,const vector<C3>&c){vector<array<int,6>> m;for(auto a:c){auto[x,y,z]=a;m.push_back({F.M[x][x],F.M[y][y],F.M[z][z],F.M[x][y],F.M[x][z],F.M[y][z]});}int r=0;for(int j=0;j<6&&r<6;j++){int t=r;while(t<6&&!m[t][j])t++;if(t==6)continue;swap(m[t],m[r]);int a=F.inv[m[r][j]];for(int k=j;k<6;k++)m[r][k]=F.M[m[r][k]][a];for(int i=r+1;i<6;i++)if(m[i][j]){int b=m[i][j];for(int k=j;k<6;k++)m[i][k]=F.sub(m[i][k],F.M[b][m[r][k]]);}r++;}return r;}
void run(int q){Ext E(q);int np=q*q+q+1;vector<C3> cs;for(int b=0;b<q;b++)for(int c=0;c<q;c++)cs.push_back({1,b,c});for(int c=0;c<q;c++)cs.push_back({0,1,c});cs.push_back({0,0,1});assert((int)cs.size()==np);
 vector<char>seen(E.Q);int orbits=0;u64 arc=0,one=0,four=0;auto begin=chrono::steady_clock::now();
 for(int z=q;z<E.Q;z++)if(!seen[z]){orbits++;for(int w:E.orbit(z)){assert(!seen[w]);seen[w]=1;}int z2=E.mul(z,z);vector<int>x,y;for(auto c:cs){int u=E.add(E.add(c[0],E.mul(c[1],z)),E.mul(c[2],z2));assert(u);x.push_back(E.normal[u]);y.push_back(E.normal[E.inv(u)]);}assert(set<int>(x.begin(),x.end()).size()==x.size());
  unordered_map<u64,uint8_t> counts;counts.reserve((size_t)np*(np-1)*(np-2)/6);
  for(int i=0;i<np;i++)for(int j=i+1;j<np;j++)for(int k=j+1;k<np;k++){u64 b=E.plane3(y[i],y[j],y[k]);if(b){auto&v=counts[b];v++;assert(v<=20);}}
  for(auto [b,cnt]:counts)if(cnt>=11){vector<int>ids;for(int i=0;i<np;i++)if(E.inplane(y[i],b))ids.push_back(i);assert(ids.size()==6);int tx=0,ty=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)for(int k=j+1;k<6;k++){tx+=det3(E.F,cs[ids[i]],cs[ids[j]],cs[ids[k]])==0;ty+=E.plane3(y[ids[i]],y[ids[j]],y[ids[k]])==0;}assert(ty==20-cnt);assert(tx==ty);assert(tx==0||tx==1||tx==4);if(tx==0){vector<C3> p;for(int i:ids)p.push_back(cs[i]);assert(conicrank(E.F,p)==6);arc++;}else if(tx==1)one++;else four++;}
  if(orbits%10==0)cerr<<"q="<<q<<" orbit="<<orbits<<"/"<<q*q+1<<" types "<<arc<<","<<one<<","<<four<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }
 assert(orbits==q*q+1);for(int z=q;z<E.Q;z++)assert(seen[z]);u64 prog=(u64)(q*q+1)*(q+1)*q*(q-1)*(q-2)/24;assert(four==prog);u64 total=arc+one+four;
 cout<<"q="<<q<<" orbits="<<orbits<<" normalized: arc="<<arc<<" one="<<one<<" four="<<four<<" total="<<total<<" supports="<<total*E.N<<" words="<<total*E.N*(q-1)<<"\n";
 map<int,u64> expected={{3,1210},{5,343640},{7,17926400}};if(expected.count(q))assert(total*E.N==expected[q]);
}
int main(int argc,char**argv){for(int i=1;i<argc;i++)run(stoi(argv[i]));}

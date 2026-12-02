#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <map>
#include <string>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using U=__uint128_t; using V=array<U,4>; using L=vector<V>; using boost::multiprecision::cpp_int;
U add(U a,U b){U c; if(__builtin_add_overflow(a,b,&c)) throw 1;return c;} U mul(U a,U b){U c;if(__builtin_mul_overflow(a,b,&c))throw 2;return c;}
V join(V a,V b){return {mul(a[0],b[0]),add(mul(a[0],b[1]),mul(a[1],b[0])),add(a[2],b[2]),add(add(a[3],b[3]),mul(a[2],b[2]))};}
V child(V a){return {a[2],a[1],a[0],a[3]};} V root(V a){return {add(a[0],a[1]),a[0],a[2],a[3]};}
string dec(U v){if(!v)return "0";string s;while(v){s+='0'+v%10;v/=10;}reverse(s.begin(),s.end());return s;}
L prune(L a){if(a.empty())return a;sort(a.begin(),a.end(),greater<V>());a.erase(unique(a.begin(),a.end()),a.end());vector<U> y;for(auto v:a)y.push_back(v[1]);sort(y.begin(),y.end());y.erase(unique(y.begin(),y.end()),y.end());size_t base=1;while(base<y.size())base*=2;vector<map<U,U>> m(2*base);L out;for(V v:a){size_t pos=lower_bound(y.begin(),y.end(),v[1])-y.begin()+base;bool dominated=false;size_t lo=pos,hi=base+y.size();auto check=[&](size_t k){auto it=m[k].lower_bound(v[2]);return it!=m[k].end() && it->second>=v[3];};while(lo<hi){if(lo&1)dominated|=check(lo++);if(hi&1)dominated|=check(--hi);lo/=2;hi/=2;}if(dominated)continue;out.push_back(v);for(size_t k=pos;k;k/=2){auto &s=m[k];auto it=s.lower_bound(v[2]);if(it!=s.end()&&it->second>=v[3])continue;if(it!=s.end()&&it->first==v[2])it=s.erase(it);while(it!=s.begin()){auto prev=std::prev(it);if(prev->second>v[3])break;s.erase(prev);}s.emplace(v[2],v[3]);}}return out;}
void accumulate(L &out,const L&a,const L&b,bool attach){for(V x:a)for(V y:b){V z=join(child(x),y);out.push_back(attach?root(z):z);}if(out.size()>150000)out=prune(move(out));}
cpp_int ipow(cpp_int a,int n){cpp_int r=1;while(n){if(n&1)r*=a;a*=a;n>>=1;}return r;}
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):159;vector<L> F(N+1),R(N+1),B(N+1);vector<array<L,6>> H(min(N,81)+1);F[0]={{1,0,0,0}};vector<U> path(N+1);path[1]=1; if(N>=2)path[2]=1;if(N>=3)path[3]=1;for(int n=4;n<=N;n++)path[n]=add(path[n-2],path[n-3]);cpp_int a("132471795724474"),b("132471795724475"),d("100000000000000");assert(a*a*a-a*d*d-d*d*d<0&&b*b*b-b*d*d-d*d*d>0);
for(int n=1;n<=N;n++){for(V x:F[n-1])R[n].push_back(root(x));R[n]=prune(move(R[n]));L multif;for(int i=1;i<=n/2;i++)accumulate(multif,R[i],F[n-i],false);multif=prune(move(multif));F[n]=multif;for(V x:R[n])F[n].push_back(child(x));F[n]=prune(move(F[n]));
L br;for(int i=1;i<=(n-1)/2;i++)accumulate(br,R[i],F[n-1-i],true);for(V v:B[n-1])br.push_back(root(child(v)));B[n]=prune(move(br));U M=0,nonpath=0,diam=0;for(V v:R[n])M=max(M,add(v[0],v[3]));for(V v:B[n-1])nonpath=max(nonpath,add(add(v[1],v[2]),v[3]));
if(n<=81){H[n][0]=R[n];for(int h=1;h<=5;h++){L q;for(int i=h;i<n;i++)accumulate(q,H[i][h-1],F[n-1-i],true);H[n][h]=prune(move(q));}for(V v:H[n][5])diam=max(diam,add(v[0],v[3]));}
U expected=path[n];bool pathwin=n<=3||(n>=77&&n<=79)||n>=82;if(n>=4&&n<=18)expected=U(n-1)*(n-2)/2;else if(!pathwin){int k=(n+3)/5,aa=5*k-(n-1);if(n==22)expected=348;else{expected=1;for(int i=0;i<aa;i++)expected*=3;for(int i=aa;i<k;i++)expected*=4;expected+=3*aa+6*(k-aa);}}assert(M==expected);if(pathwin)assert(nonpath<M);if(!pathwin&&n<=81)assert(diam<M);
if(n<=76){cpp_int lhsFactor=ipow(d*10000,n),rhs=ipow(a*9961,n);for(V v:R[n])assert(cpp_int(add(v[1],v[2]))*lhsFactor<=rhs);}else{cpp_int lhsFactor=ipow(d,2*n)*(2*b*a*a+d*d*d),rhs=ipow(a,2*n+5);auto normcheck=[&](const L&l,int num,int den){for(V v:l){cpp_int A=v[0],Bv=v[1],C=v[2];cpp_int poly=A*A*d*d+Bv*Bv*a*d+C*C*a*a;assert(poly*lhsFactor*den<rhs*num);}};normcheck(R[n],100001,100000);normcheck(B[n],999,1000);}
cout<<n<<","<<dec(M)<<","<<dec(nonpath)<<","<<dec(diam)<<","<<R[n].size()<<","<<F[n].size()<<","<<B[n].size()<<endl;}}

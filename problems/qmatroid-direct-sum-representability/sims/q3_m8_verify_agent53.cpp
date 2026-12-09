// Independent certificate verifier: direct polynomial arithmetic; colex quadruple bitset.
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
constexpr int Q=6561,M=Q-1;
int add(int a,int b){int c=0,p=1;for(int j=0;j<8;j++,p*=3,a/=3,b/=3)c+=((a%3+b%3)%3)*p;return c;}
int neg(int a){return add(a,a);}
int mul(int a,int b){int c[15]={};for(int i=0;i<8;i++,a/=3){int v=b;for(int j=0;j<8;j++,v/=3)c[i+j]=(c[i+j]+a%3*(v%3))%3;}for(int k=14;k>=8;k--){int t=c[k];c[k-8]=(c[k-8]+t)%3;c[k-5]=(c[k-5]+2*t)%3;}int ans=0;for(int j=7;j>=0;j--)ans=3*ans+c[j];return ans;}
int pw(int a,int n){int v=1;for(;n;n/=2,a=mul(a,a))if(n%2)v=mul(v,a);return v;}
uint64_t C(int n,int k){if(n<k)return 0;uint64_t v=1;for(int i=1;i<=k;i++)v=v*(n-i+1)/i;return v;}
int main(int argc,char**argv){assert(argc==2);vector<int> inv(Q),classid(Q,-1),seen(Q);int x=1;for(int i=0;i<M;i++){assert(x&&!seen[x]);seen[x]=1;x=mul(x,3);}assert(x==1);for(int a=1;a<Q;a++){inv[a]=pw(a,Q-2);assert(mul(a,inv[a])==1);}int n=0;for(int r=3;r<Q;r++)if(classid[r]<0){array<int,4> p{1,r,add(r,1),add(r,2)};int count=0;for(int a:p)for(int b:p)if(a!=b){int v=mul(a,inv[b]);for(int y:{v,neg(v)}){assert(y>=3&&(classid[y]==-1||classid[y]==n));if(classid[y]==-1){classid[y]=n;count++;}}}assert(count==6||count==24);n++;}assert(n==274);uint64_t total=C(n,4);vector<uint64_t> mask((total+63)/64);ifstream f(argv[1]);assert(f);int line=0;array<int,4>b;while(f>>b[0]>>b[1]>>b[2]>>b[3]){assert(b[0]==1);line++;vector<int> W{0};for(int a:b){assert(a>0&&a<Q);int k=W.size();for(int i=0;i<k;i++){assert(W[i]!=a);W.push_back(add(W[i],a));}for(int i=0;i<k;i++)W.push_back(add(W[i],neg(a)));}vector<int> P;for(int a:W)if(a&&a<neg(a))P.push_back(a);assert(P.size()==40);vector<bool> used(n);for(int a:P)for(int b:P)if(a!=b){int r=mul(a,inv[b]);assert(r>=3&&classid[r]>=0);used[classid[r]]=true;}vector<int> s;for(int i=0;i<n;i++)if(used[i])s.push_back(i);for(int d=3;d<(int)s.size();d++){uint64_t D=C(s[d],4);for(int c=2;c<d;c++){uint64_t E=D+C(s[c],3);for(int b=1;b<c;b++){uint64_t F=E+C(s[b],2);for(int a=0;a<b;a++){uint64_t z=F+s[a];assert(z<total);mask[z/64]|=1ULL<<(z%64);}}}}}assert(f.eof()&&line==595);uint64_t cover=0;for(auto u:mask)cover+=__builtin_popcountll(u);cout<<"certificate rows "<<line<<"; classes "<<n<<"; covered "<<cover<<" / "<<total<<"\n";assert(cover==total);}

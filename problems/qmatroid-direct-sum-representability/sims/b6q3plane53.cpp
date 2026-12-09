// Search ternary mixed endpoint U_{2,6}+U_{1,2}, m=10, quadratic ratio.
// W={(x,x^9+a):x in K,a in E}; exact good-coset projective plane search.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
constexpr int K=59049,V=531441,H=729,Q=19683;
int p3[13];uint16_t add6[H][H],neg6[H];int kl[ K ],ke[2*(K-1)],frob[K],normQ[Q],embed[Q];
int lowmod,r,rc[9],goodN;
vector<uint8_t> good(V),allowed(Q);
int add(int a,int b){return add6[a%H][b%H]+H*add6[a/H][b/H];}
int neg(int a){return neg6[a%H]+H*neg6[a/H];}
int scale(int a,int c){return c==0?0:c==1?a:neg(a);}
int mul(int a,int b){return a&&b?ke[kl[a]+kl[b]]:0;}
int inv(int a){assert(a);return ke[K-1-kl[a]];}
int xp(int a){int h=a/19683,z=(a%19683)*3;return h?add(z,scale(lowmod,h)):z;}
void setup(){p3[0]=1;for(int i=1;i<13;i++)p3[i]=p3[i-1]*3;
 for(int a=0;a<H;a++){int n=0;for(int i=0;i<6;i++)n+=(3-a/p3[i]%3)%3*p3[i];neg6[a]=n;for(int b=0;b<H;b++){int s=0;for(int i=0;i<6;i++)s+=((a/p3[i]+b/p3[i])%3)*p3[i];add6[a][b]=s;}}
 for(int f=1;f<K;f++){if(f%3==0)continue;lowmod=neg(f);int a=1;vector<uint8_t> seen(K);int j=0;for(;j<K-1;j++){if(!a||seen[a])break;seen[a]=1;kl[a]=j;ke[j]=ke[j+K-1]=a;a=xp(a);}if(j==K-1&&a==1){cout<<"modulus lower "<<f<<endl;break;}assert(f<K-1);}
 r=ke[(K-1)/8];assert(mul(r,r)!=1&&mul(mul(r,r),mul(r,r))==2);for(int a=0;a<9;a++)rc[a]=add(a%3,scale(r,a/3));
 // R0 inverse Frobenius graph restricted to Tr_{K/E}(z)=0.
 vector<uint8_t> badslope(K);int nbad=0;for(int z=1;z<K;z++){int tr=0,a=z;for(int i=0;i<5;i++){tr=add(tr,a);a=ke[(9*kl[a])%(K-1)];}assert(a==z);if(!tr){int s=ke[((6561-1)*int64_t(kl[z]))%(K-1)];if(!badslope[s]){badslope[s]=1;nbad++;}}}assert(nbad==820);
 for(int x=0;x<K;x++){frob[x]=x?ke[(9*kl[x])%(K-1)]:0;for(int a=0;a<9;a++){int v=x+K*a;if(!x)good[v]=1;else good[v]=!badslope[mul(add(frob[x],rc[a]),inv(x))];goodN+=good[v];}}
 cout<<"ratio "<<r<<" good "<<goodN<<" bad slopes "<<nbad<<endl;
 for(int a=1;a<Q;a++){int k=0;while(a/p3[k]%3==0)k++;normQ[a]=a/p3[k]%3==1?a:neg(a);}
}
int rtimes(int a){int x=a%K,b=a/K,y=mul(r,rc[b]);int i=find(rc,rc+9,y)-rc;assert(i<9);return mul(r,x)+K*i;}
int insert(int *piv,int a){for(int i=11;i>=0;i--){int c=a/p3[i]%3;if(!c)continue;if(piv[i])a=add(a,scale(piv[i],3-c));else{piv[i]=scale(a,c);return 1;}}return 0;}
int erank(const vector<int>&xs){int piv[12]={},rank=0;for(int a:xs){rank+=insert(piv,a);rank+=insert(piv,rtimes(a));}assert(rank%2==0);return rank/2;}
vector<int> span(const vector<int>&xs){vector<int>s={0};for(int a:xs){int n=s.size();for(int i=0;i<n;i++){s.push_back(add(s[i],a));s.push_back(add(s[i],neg(a)));}}return s;}
bool validadd(const vector<int>&s,int a){for(int x:s)if(!good[add(x,a)])return false;return true;}
bool witness(const vector<int>&xs){if(erank(xs)!=(int)xs.size())return false;for(int v:span(xs))if(!good[v])return false;return true;}
// All quotient points whose cosets contain only good points.
// Every good rank-six extension is a projective plane inside this point set.
struct CoreResult{int n=0,lines=0,planes=0;bool solved=false;};
CoreResult core(vector<int> xs){CoreResult res;int piv[12]={};for(int x:xs)assert(insert(piv,x));int free[9],nf=0;for(int i=0;i<12;i++)if(!piv[i])free[nf++]=i;assert(nf==9);vector<int>s=span(xs),pts;fill(allowed.begin(),allowed.end(),0);
 for(int a=0;a<Q;a++){int b=0;for(int j=0;j<9;j++)b+=a/p3[j]%3*p3[free[j]];embed[a]=b;if(a&&normQ[a]==a&&validadd(s,b)){pts.push_back(a);allowed[a]=1;allowed[neg(a)]=1;}}
 res.n=pts.size();vector<array<int,2>> lines;
 for(int i=0;i<(int)pts.size();i++){int a=pts[i];for(int j=i+1;j<(int)pts.size();j++){int b=pts[j];int c=normQ[add(a,b)],d=normQ[add(a,neg(b))];if(c<=b||d<=b||!allowed[c]||!allowed[d])continue;vector<int> ys=xs;ys.push_back(embed[a]);ys.push_back(embed[b]);if(erank(ys)!=5)continue;lines.push_back({a,b});}}
 res.lines=lines.size();
 for(auto ab:lines){int a=ab[0],b=ab[1];int l[9]={0,a,neg(a),b,neg(b),add(a,b),add(a,neg(b)),add(neg(a),b),add(neg(a),neg(b))};for(int z:pts){if(z<=b||find(l,l+9,z)!=l+9)continue;bool ok=true;for(int t:l)if(!allowed[add(z,t)]){ok=false;break;}if(!ok)continue;res.planes++;vector<int>ys=xs;ys.push_back(embed[a]);ys.push_back(embed[b]);ys.push_back(embed[z]);if(!witness(ys))continue;cout<<"WITNESS";for(int x:ys)cout<<" "<<x;cout<<"\nG";for(int a:ys){int x=a%K,y=add(frob[x],rc[a/K]);cout<<" ("<<x<<","<<y<<")";}cout<<endl;res.solved=true;return res;}}
 return res;
}
int main(int argc,char**argv){setup();uint64_t seed=argc>1?stoull(argv[1]):5361;int iters=argc>2?atoi(argv[2]):100000;mt19937_64 gen(seed);vector<pair<int,vector<int>>>elite;int bn=0,bl=0,bp=0;uint64_t totlines=0;for(int it=0;it<iters;it++){vector<int>xs,s={0};if(!elite.empty()&&gen()%100<70){xs=elite[gen()%elite.size()].second;int k=gen()%3;xs.erase(xs.begin()+k);s=span(xs);}while(xs.size()<3){int a=gen()%V;if(!validadd(s,a))continue;auto ys=xs;ys.push_back(a);if(erank(ys)!=(int)ys.size())continue;xs=ys;s=span(xs);}auto R=core(xs);if(R.solved)return 0;totlines+=R.lines;
  int score=R.lines*2+R.n;elite.push_back({score,xs});sort(elite.begin(),elite.end(),[](auto&a,auto&b){return a.first>b.first;});if(elite.size()>60)elite.resize(60);
  if(R.n>bn||R.lines>bl||R.planes>bp){bn=max(bn,R.n);bl=max(bl,R.lines);bp=max(bp,R.planes);cout<<"BEST n "<<R.n<<" lines "<<R.lines<<" planes "<<R.planes<<" core";for(int a:xs)cout<<" "<<a;cout<<" it "<<it<<endl;}
  if(it%1000==999)cout<<"progress "<<it+1<<" maxpts "<<bn<<" maxlines "<<bl<<" maxplanes "<<bp<<" totlines "<<totlines<<endl;
 }cout<<"DONE "<<iters<<" maxpts "<<bn<<" maxlines "<<bl<<" maxplanes "<<bp<<" totlines "<<totlines<<endl;}

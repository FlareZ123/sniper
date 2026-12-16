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
int lowmod,r,rc[9],goodN,expo=1,twist=0;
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
 // Scattered R0 graph: pure Frobenius or twisted binomial with norm(twist)!=1.
 int Qpow[5]={1,9,81,729,6561};int delta=twist?ke[twist]:0;assert(!delta||((int64_t(kl[delta])*((K-1)/8))%(K-1))!=0);int adjdelta=delta?ke[(int64_t(Qpow[5-expo])*kl[delta])%(K-1)]:0;cout<<"expo "<<expo<<" delta "<<delta<<endl;
 vector<uint8_t> badslope(K);int nbad=0;for(int z=1;z<K;z++){int tr=0,a=z;for(int i=0;i<5;i++){tr=add(tr,a);a=ke[(9*kl[a])%(K-1)];}assert(a==z);if(!tr){int sl=ke[(Qpow[5-expo]*int64_t(kl[z]))%(K-1)];if(delta)sl=add(sl,mul(delta,ke[(Qpow[expo]*int64_t(kl[z]))%(K-1)]));int s=mul(sl,inv(z));if(!badslope[s]){badslope[s]=1;nbad++;}}}assert(nbad==820);
 for(int x=0;x<K;x++){frob[x]=x?ke[(int64_t(Qpow[expo])*kl[x])%(K-1)]:0;if(delta&&x)frob[x]=add(frob[x],mul(adjdelta,ke[(int64_t(Qpow[5-expo])*kl[x])%(K-1)]));for(int a=0;a<9;a++){int v=x+K*a;if(!x)good[v]=1;else good[v]=!badslope[mul(add(frob[x],rc[a]),inv(x))];goodN+=good[v];}}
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

struct Candidate{int score;vector<int> xs;};
int defects(const vector<int>&xs){int bad=0;for(int a:span(xs))bad+=!good[a];assert(bad%2==0);return bad/2;}
vector<int> randcore(const vector<int>&xs,int dim,mt19937_64&gen){auto S=span(xs);vector<int> out;int piv[12]={};while((int)out.size()<dim){int x=S[gen()%S.size()];if(insert(piv,x))out.push_back(x);}return out;}
// All two-dimensional quotient extensions of a fixed rank-four core.
Candidate extend2(vector<int> xs,int lim,mt19937_64&gen){
 assert(xs.size()==4&&erank(xs)==4);auto s=span(xs);int base=0;for(int a:s)base+=!good[a];assert(base%2==0);base/=2;if(base>lim)return {lim+1,{}};
 int piv[12]={};for(int a:xs)assert(insert(piv,a));int free[8],nf=0;for(int i=0;i<12;i++)if(!piv[i])free[nf++]=i;assert(nf==8);
 constexpr int P=6561;int weights[P],rep[P],normal[P];vector<int> pts;
 for(int a=1;a<P;a++){int k=0;while(!((a/p3[k])%3))k++;normal[a]=(a/p3[k]%3)==1?a:neg(a);}
 weights[0]=0;rep[0]=0;fill(weights+1,weights+P,lim+1);
 for(int a=1;a<P;a++)if(normal[a]==a){int v=0;for(int j=0;j<8;j++)v+=a/p3[j]%3*p3[free[j]];rep[a]=v;rep[neg(a)]=neg(v);int w=0;for(int x:s){w+=!good[add(x,v)];if(w+base>lim)break;}weights[a]=weights[neg(a)]=w;if(w+base<=lim){auto ys=xs;ys.push_back(v);if(erank(ys)==5)pts.push_back(a);else weights[a]=weights[neg(a)]=lim+1;}}
 sort(pts.begin(),pts.end(),[&](int a,int b){return weights[a]!=weights[b]?weights[a]<weights[b]:a<b;});int best=lim+1,n=0;Candidate out{best,{}};
 for(int i=0;i<(int)pts.size();i++){int a=pts[i],wa=weights[a];if(2*wa+base>min(lim,best+1))break;for(int j=i+1;j<(int)pts.size();j++){int b=pts[j],wb=weights[b];int bound=min(lim,best+1);if(wa+wb+base>bound)break;int c=normal[add(a,b)],d=normal[add(a,neg(b))];int wc=weights[c],wd=weights[d];if(wc<wb||wd<wb||(wc==wb&&c<b)||(wd==wb&&d<b))continue;int score=base+wa+wb+wc+wd;if(score>bound)continue;auto ys=xs;ys.push_back(rep[a]);ys.push_back(rep[b]);if(erank(ys)!=6)continue;
  if(score<best){best=score;out={score,ys};n=1;if(best==0){assert(defects(ys)==0);return out;}}
  else if(score==best&&gen()%++n==0)out={score,ys};
  else if(score==best+1&&gen()%1000==0)out={score,ys};
 }}if(!out.xs.empty())assert(defects(out.xs)==out.score);return out;
}
void printw(const Candidate&C){cout<<"WITNESS";for(int x:C.xs)cout<<" "<<x;cout<<"\nG";for(int a:C.xs){int x=a%K,y=add(frob[x],rc[a/K]);cout<<" ("<<x<<","<<y<<")";}cout<<endl;}
int main(int argc,char**argv){if(argc>3)expo=atoi(argv[3]);if(argc>4)twist=atoi(argv[4]);assert(expo==1||expo==2);setup();uint64_t seed=argc>1?stoull(argv[1]):5361;int iters=argc>2?atoi(argv[2]):100000;mt19937_64 gen(seed);vector<Candidate>pool;int glob=365;Candidate T{365,{}};
 for(int it=0;it<iters;it++){
  if(T.xs.empty()||it%50==0){vector<int>xs,s={0};while(xs.size()<6){int a=gen()%V;if(xs.size()<4&&!validadd(s,a))continue;auto ys=xs;ys.push_back(a);if(erank(ys)!=(int)ys.size())continue;xs=ys;s=span(xs);}T={defects(xs),xs};if(!pool.empty()&&gen()%3)T=pool[gen()%pool.size()];}
  vector<int> xs=randcore(T.xs,4,gen);int lim=min(364,T.score+(gen()%5==0?4:1));Candidate C=extend2(xs,lim,gen);if(!C.xs.empty())T=C;
  if(T.score<glob){glob=T.score;cout<<"BEST "<<glob<<" it "<<it<<" xs";for(int a:T.xs)cout<<" "<<a;cout<<endl;}
  if(!T.score){printw(T);return 0;}
  if(T.score<=glob+4){pool.push_back(T);sort(pool.begin(),pool.end(),[](auto&a,auto&b){return a.score<b.score;});if(pool.size()>50)pool.resize(50);}
  if(it%1000==999)cout<<"progress "<<it+1<<" best "<<glob<<" cur "<<T.score<<" pool "<<pool.size()<<endl;
 }cout<<"DONE best "<<glob<<endl;
}

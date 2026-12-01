// Exact rational numerator by summing lex-prefix split histories.
// m <= 6 (64 columns), symmetric Gram bits lower-triangular order.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using I=__int128_t;
using U=uint64_t;
using Poly=vector<cpp_int>;
int m,d,L,BF;
vector<int> W,outer;
vector<vector<U>> masks;
vector<vector<pair<int,U>>> jumps;
vector<int> lambda_values,exps;
map<int,int> idx;
vector<int> val;
vector<vector<pair<int,int>>> tr;
unordered_map<U,I> hist;
array<int,6> row{};
long long good=0,chars=0,chains=0;
int pop(U x){return __builtin_popcountll(x);}
int bindex(int i,int j){if(i<j)swap(i,j);return i*(i+1)/2+j;}
void enum_gram(int j,int done,int g){
 if(j==m){if(done==BF){assert(W[g]==0);W[g]=1;good++;}return;}
 int known=row[j]&((1<<j)-1);
 for(int suf=0;suf<(1<<(m-j));suf++){
  int x=known|(suf<<j),newdone=done;bool ok=true;
  for(int i=0;i<m-1;i++)if(!(done>>i&1)){
   int a=x>>i&1,b=x>>(i+1)&1;if(a<b){ok=false;break;}if(a>b)newdone|=1<<i;
  }
  if(!ok)continue;
  int ng=g;for(int i=j;i<m;i++)if(x>>i&1)ng|=1<<bindex(i,j);
  for(int i=0;i<m;i++)if(x>>i&1)row[i]|=1<<j;
  enum_gram(j+1,newdone,ng);
  for(int i=0;i<m;i++)row[i]&=~(1<<j);
 }
}
void walsh(){for(int b=1;b<(1<<d);b<<=1)for(int j=0;j<(1<<d);j+=2*b)for(int i=0;i<b;i++){int x=W[j+i],y=W[j+i+b];W[j+i]=x+y;W[j+i+b]=x-y;}}
void init(int mm){m=mm;assert(m>=1&&m<=6);d=m*(m+1)/2;L=1<<(m-1);BF=L-1;
 W.assign(1<<d,0);enum_gram(0,0,0);assert(W[0]==(m==1));
 if(m<=5){long long ct=0;for(int g=0;g<(1<<d);g++){
  int prev=1<<m;bool ok=true;for(int i=0;i<m;i++){
   int r=0;for(int j=0;j<m;j++)r=2*r+(g>>bindex(i,j)&1);
   if(r>=prev){ok=false;break;}prev=r;
  }assert(bool(W[g])==ok);ct+=ok;
 }assert(ct==good);}
 walsh();assert(W[0]==good);
 masks.assign(L,vector<U>(L));jumps.resize(L);outer.resize(1<<m);
 for(int x=0;x<(1<<m);x++)for(int i=0;i<m;i++)for(int j=0;j<=i;j++)if((x>>i&1)&&(x>>j&1))outer[x]|=1<<bindex(i,j);
 for(int B=0;B<L;B++)for(int x=0;x<(1<<m);x++){
  int C=B;bool ok=true;for(int i=0;i<m-1;i++)if(!(B>>i&1)){
   int a=x>>i&1,b=x>>(i+1)&1;if(a>b){ok=false;break;}if(a<b)C|=1<<i;
  }
  if(ok)masks[B][C]|=U(1)<<x;
 }
 for(int B=0;B<L;B++)for(int C=B+1;C<L;C++)if(masks[B][C])jumps[B].push_back({C,masks[B][C]});
 for(int k=1;k<=m;k++){
  int r=min(m,2*k)-k;
  idx[1<<k]=lambda_values.size();lambda_values.push_back(1<<k);exps.push_back(r+1);
  if(r){idx[-(1<<k)]=lambda_values.size();lambda_values.push_back(-(1<<k));exps.push_back(r);}
 }
 val.resize(L);tr.resize(L);
}
U factor(int v){if(!v)return 0;auto it=idx.find(v);assert(it!=idx.end());return U(1)<<(3*it->second);}
void dfs(int B,int steps,U key,I w){
 key+=factor(val[B]);if(B==BF){hist[key|(U(steps)<<48)]+=w;chains++;return;}
 for(auto[C,t]:tr[B])if(t)dfs(C,steps+1,key,w*t);
}
Poly mul(Poly a,int v){Poly b(a.size()+1);for(size_t i=0;i<a.size();i++){b[i]+=a[i];b[i+1]-=a[i]*v;}return b;}
bool divide(Poly &a,int v){if(a.size()<2)return false;Poly b(a.size());b[0]=a[0];for(size_t i=1;i<a.size();i++)b[i]=a[i]+v*b[i-1];if(b.back()!=0)return false;b.pop_back();a=move(b);return true;}
cpp_int as_int(I x){bool neg=x<0;if(neg)x=-x;cpp_int y=U(x>>64);y<<=64;y+=U(x);return neg?-y:y;}
void print_poly(string name,Poly const&p){cout<<name<<":";for(auto& x:p)cout<<" "<<x;cout<<"\n";}
int main(int argc,char**argv){assert(argc==2);init(stoi(argv[1]));cerr<<"m="<<m<<" |G|="<<good<<" nonzero W="<<count_if(W.begin(),W.end(),[](int w){return w!=0;})<<" states="<<L<<endl;
 for(int h=0;h<(1<<d);h++)if(W[h]){
  U nm=0;for(int x=0;x<(1<<m);x++)if(pop(h&outer[x])&1)nm|=U(1)<<x;
  for(int B=0;B<L;B++){
   U a=masks[B][B];val[B]=pop(a)-2*pop(a&nm);
   tr[B].clear();for(auto[C,b]:jumps[B]){int t=pop(b)-2*pop(b&nm);if(t)tr[B].push_back({C,t});}
  }
  dfs(0,0,0,W[h]);chars++;
 }
 cerr<<"characters="<<chars<<" nonzero chains="<<chains<<" hist="<<hist.size()<<endl;
 Poly D{1};for(size_t i=0;i<exps.size();i++)for(int j=0;j<exps[i];j++)D=mul(D,lambda_values[i]);
 Poly P(D.size()+m-1);for(auto[key,w]:hist)if(w){
  int e=key>>48;Poly Q=D;for(size_t i=0;i<exps.size();i++){
   int r=(key>>(3*i))&7;assert(r<=exps[i]);while(r--)assert(divide(Q,lambda_values[i]));
  }
  cpp_int z=as_int(w);for(size_t j=0;j<Q.size();j++)P[e+j]+=z*Q[j];
 }
 for(auto &x:P){assert(x%(1<<d)==0);x/=(1<<d);}while(P.size()>1&&P.back()==0)P.pop_back();
 cout<<"m "<<m<<" G "<<good<<"\n";print_poly("D",D);print_poly("P",P);
 Poly Q=P,R=D;vector<int> reduced=exps;for(size_t i=0;i<exps.size();i++)while(reduced[i]&&divide(Q,lambda_values[i])){assert(divide(R,lambda_values[i]));reduced[i]--;}
 print_poly("reduced P",Q);print_poly("reduced D",R);cout<<"poles:";for(size_t i=0;i<exps.size();i++)if(reduced[i])cout<<" "<<lambda_values[i]<<"^"<<reduced[i];cout<<"\n";
 vector<cpp_int>a(max<size_t>(32,P.size()));for(size_t n=0;n<a.size();n++){if(n<P.size())a[n]=P[n];for(size_t j=1;j<D.size()&&j<=n;j++)a[n]-=D[j]*a[n-j];assert(a[n]>=0);}print_poly("a",a);
 if(m>=2){long long s=0;for(int i=0;i<m-1;i++)s+=W[(1<<bindex(i,i))|(1<<bindex(i+1,i))]-W[(1<<bindex(i+1,i+1))|(1<<bindex(i+1,i))];cout<<"subdominant Walsh sum "<<s<<"\n";}
}

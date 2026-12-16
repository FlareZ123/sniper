#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;
using W=__uint128_t;
constexpr int N=10;
U mod,inv[N+1],step[N],seed=0x9e3779b97f4a7c15ULL;
long long necklaces[11],cycles[11],invalid[11],states[11],fulltests,failed,hitprunes[11];
U random64(){seed^=seed<<13;seed^=seed>>7;seed^=seed<<17;return seed;}
U mul(U a,U b){return mod<=UINT32_MAX?a*b%mod:U(W(a)*b%mod);}
U invsmall(int a){for(int k=0;k<a;k++)if((1+k*mod)%a==0)return (1+k*mod)/a;abort();}
void setup(U m){mod=m;for(int a=1;a<=N;a++)inv[a]=invsmall(a);for(int a=1;a<N;a++)step[a]=mul(N,inv[a]);}
bool check_assignment(const U*x,int k,const int*perm,U*out){for(int i=0;i<k;i++){U y=(i+1)*x[perm[i]]%mod;for(int j=0;j<i;j++)if(out[j]==y)return false;out[i]=y;}return true;}
bool dfs_good(const U*x,int k,int i,int mask,int*perm,U*out){if(i==k)return true;for(int j=0;j<k;j++)if(!(mask>>j&1)){U y=(i+1)*x[j]%mod;bool ok=true;for(int h=0;h<i;h++)if(out[h]==y){ok=false;break;}if(!ok)continue;out[i]=y;perm[i]=j;if(dfs_good(x,k,i+1,mask|1<<j,perm,out))return true;}return false;}
using Fset=vector<U>;
Fset forb(const U*x,int k,const U*out){Fset f;f.reserve(k*(N-k));for(int i=0;i<k;i++)for(int s=k+1;s<=N;s++){U v=mul(out[i],inv[s]);if(!binary_search(x,x+k,v))f.push_back(v);}sort(f.begin(),f.end());f.erase(unique(f.begin(),f.end()),f.end());return f;}
bool intersect(const Fset&a,const Fset&b){size_t i=0,j=0;while(i<a.size()&&j<b.size()){if(a[i]==b[j])return true;if(a[i]<b[j])i++;else j++;}return false;}
Fset intersection(const Fset&a,const Fset&b){Fset c;set_intersection(a.begin(),a.end(),b.begin(),b.end(),back_inserter(c));return c;}
// Finite hitting-set impossibility, using at most 32 sampled good assignments.
// A mask corresponds to one residue.  Dominated masks can safely be deleted.
struct Cover {vector<U> masks; vector<vector<int>> by; U all; int cap=3000,nodes=0;
 bool possible(U left,int t){if(!left)return true;if(!t)return false;if(++nodes>cap)return true;int mx=0;for(U m:masks)mx=max(mx,__builtin_popcountll(m&left));if(!mx||mx*t<__builtin_popcountll(left))return false;
 int bit=-1;size_t z=SIZE_MAX;for(int j=0;j<(int)by.size();j++)if(left>>j&1){if(by[j].size()<z){z=by[j].size();bit=j;}}
 if(bit<0)abort();for(int i:by[bit])if(possible(left&~masks[i],t-1))return true;return false;}
};
Cover cover(const vector<Fset>&fs){vector<pair<U,U>> p;for(int i=0;i<(int)fs.size();i++)for(U v:fs[i])p.push_back({v,U(1)<<i});sort(p.begin(),p.end());vector<U> ms;for(size_t i=0;i<p.size();){size_t j=i+1;U b=p[i].second;while(j<p.size()&&p[j].first==p[i].first){b|=p[j].second;j++;}ms.push_back(b);i=j;}sort(ms.begin(),ms.end());ms.erase(unique(ms.begin(),ms.end()),ms.end());sort(ms.begin(),ms.end(),[](U a,U b){return __builtin_popcountll(a)>__builtin_popcountll(b);});Cover c;c.all=(U(1)<<fs.size())-1;for(U a:ms){bool dom=false;for(U b:c.masks)if((a&b)==a){dom=true;break;}if(!dom)c.masks.push_back(a);}c.by.resize(fs.size());for(int i=0;i<(int)c.masks.size();i++)for(int j=0;j<(int)fs.size();j++)if(c.masks[i]>>j&1)c.by[j].push_back(i);return c;}
void bad(const U*x,int k,const char*why){cerr<<"BAD "<<why<<" m="<<mod<<" k="<<k<<" x=";for(int i=0;i<k;i++)cerr<<x[i]<<",";cerr<<endl;failed++;}
// Certify all 10-element supersets of this particular set S. For k<10
// the suffix [k+1,10] is ratio-Sidon (k>=4, mod>100), and a good prefix
// assignment is guaranteed by the previous sizes. Any bad extension must
// intersect every forbidden set from a good prefix assignment.
bool extend(const U*x,int k){states[k]++;int perm[N];U out[N];for(int i=0;i<k;i++)perm[i]=i;
 if(!check_assignment(x,k,perm,out)&&!dfs_good(x,k,0,0,perm,out)){bad(x,k,"prefix/full");return false;}
 if(k==N){++fulltests;return true;}
 Fset f=forb(x,k,out);if(f.empty()){hitprunes[k]++;return true;}
 if(k==N-1){ // every bad singleton must occur in every F
  for(int it=0;it<10&&!f.empty();it++){for(int i=0;i<k;i++)perm[i]=i;if(it==0)reverse(perm,perm+k);else if(it<k)rotate(perm,perm+it,perm+k);else for(int i=k-1;i>0;i--)swap(perm[i],perm[random64()%(i+1)]);if(check_assignment(x,k,perm,out))f=intersection(f,forb(x,k,out));}
  if(f.empty()){hitprunes[k]++;return true;}
 }else{
  vector<Fset> fs{f};vector<Fset> dis{f};int t=N-k;
  int attempts=k>=8?16:k>=6?32:48; // at most 32 unique F sets
  for(int it=0;it<attempts&&fs.size()<32;it++){
   for(int i=0;i<k;i++)perm[i]=i;if(it==0)reverse(perm,perm+k);else if(it<k)rotate(perm,perm+it,perm+k);else for(int i=k-1;i>0;i--)swap(perm[i],perm[random64()%(i+1)]);
   if(!check_assignment(x,k,perm,out))continue;Fset g=forb(x,k,out);if(g.empty()){hitprunes[k]++;return true;}
   if(find(fs.begin(),fs.end(),g)!=fs.end())continue;
   bool ok=true;for(const Fset&d:dis)if(intersect(d,g)){ok=false;break;}if(ok){dis.push_back(g);if((int)dis.size()>t){hitprunes[k]++;return true;}}
   if(g.size()<f.size())f=g;fs.push_back(move(g));
  }
  if(fs.size()>size_t(t)){Cover c=cover(fs);if(!c.possible(c.all,t)){hitprunes[k]++;return true;}
   // If feasible, still only recurse on v in a selected actual F. We do
   // not rely on any capped cover search returning true to exclude cases.
  }
 }
 for(U v:f){U y[N];copy(x,x+k,y);y[k]=v;sort(y,y+k+1);assert(adjacent_find(y,y+k+1)==y+k+1);if(!extend(y,k+1))return false;}
 return true;
}
bool canonical(const int*a,int l){for(int s=1;s<l;s++)if(a[s]==a[0]){for(int j=1;j<l;j++){int b=a[(s+j)%l];if(b<a[j])return false;if(b>a[j])break;}}return true;}
bool cycle(const int*a,int l){necklaces[l]++;U x[N];x[0]=1;for(int i=1;i<l;i++)x[i]=mul(x[i-1],step[a[i-1]]);assert(mul(x[l-1],step[a[l-1]])==1);sort(x,x+l);if(adjacent_find(x,x+l)!=x+l){invalid[l]++;return true;}cycles[l]++;return extend(x,l);}
int main(int argc,char**argv){if(argc<2)return 2;ifstream in(argv[1]);if(!in)return 2;U m,last=0;int l,a[N],row=0,moduli=0;int split=argc>2?atoi(argv[2]):0,parts=argc>3?atoi(argv[3]):1;assert(parts>0&&split>=0&&split<parts);int allrows=0;while(in>>m>>l){assert(l>=4&&l<=10&&m>100&&m<10000000000ULL&&gcd(m,2310ULL)==1);for(int i=0;i<l;i++){if(!(in>>a[i]))return 2;assert(a[i]>=1&&a[i]<N);}++allrows;if(m!=last){last=m;moduli++;if((moduli-1)%parts==split)setup(m);}if((moduli-1)%parts!=split)continue;++row;assert(is_sorted(a,a+l));do{if(canonical(a,l)&&!cycle(a,l))return 1;}while(next_permutation(a+1,a+l));if(row%100==0){cerr<<"progress rows="<<row<<" m="<<m<<" states="<<accumulate(states,states+11,0LL)<<" cycles="<<accumulate(cycles,cycles+11,0LL)<<endl;}}
 if(!in.eof()||allrows!=21499||moduli!=1103)return 2;
 cout<<"rows="<<row<<" total_input_moduli="<<moduli<<" split="<<split<<"/"<<parts<<" failures="<<failed<<" fulltests="<<fulltests<<endl;for(int k=4;k<=10;k++)cout<<"k="<<k<<" necklaces="<<necklaces[k]<<" cycles="<<cycles[k]<<" invalid="<<invalid[k]<<" states="<<states[k]<<" hitprunes="<<hitprunes[k]<<endl;return failed?1:0;}

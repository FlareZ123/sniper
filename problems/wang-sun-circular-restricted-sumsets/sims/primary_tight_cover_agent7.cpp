// Exact finite symbolic search of tight two-direction covers in ALL finite
// abelian q-primary groups, with prime q > c+s+1. No group-order cap.
// The proof of completeness is in the cap-17/19 manuscript.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using I=int64_t;using W=__int128_t;constexpr int MAX=16;
int q,m,n,c,s,d,kdim,D;
using V=array<I,MAX>;
struct Word{vector<int>w;int c,s,def;vector<int> eligible;};vector<Word> words;
uint64_t patterns=0, grids=0, nodes=0, rows=0, relation_tests=0;
uint64_t pattern_start=0,pattern_end=UINT64_MAX;
W absw(W a){return a<0?-a:a;}
W gcdw(W a,W b){a=absw(a);b=absw(b);while(b){W t=a%b;a=b;b=t;}return a;}
I val(I x){if(!x)return 100;I v=0;while(x%q==0){x/=q;++v;}return v;}
// Normalize by a unit of Z_(q), NEVER by q itself.
V normwide(const array<W,MAX>&a){W g=0;for(int i=0;i<kdim;i++)g=gcdw(g,a[i]);V r{};if(!g)return r;while(g%q==0)g/=q;for(int i=0;i<kdim;i++){W x=a[i]/g;if(x>numeric_limits<I>::max()||x<-W(numeric_limits<I>::max()))throw runtime_error("integer overflow");r[i]=I(x);}for(int i=0;i<kdim;i++)if(r[i]){if(r[i]<0)for(int j=i;j<kdim;j++)r[j]=-r[j];break;}return r;}
V norm(const V&a){array<W,MAX> w{};for(int i=0;i<kdim;i++)w[i]=a[i];return normwide(w);}
V sub(const V&a,const V&b){V r{};for(int i=0;i<kdim;i++)r[i]=a[i]-b[i];return r;}
bool zero(const V&a){for(int i=0;i<kdim;i++)if(a[i])return false;return true;}
V unit(int i,I h=1){V r{};r[i]=h;return r;}
V elim(const V&a,const V&b,int i){I x=a[i],y=b[i];W g=gcdw(x,y);assert(g&&y&&val(x)>=val(y));W u=W(y)/g,v=W(x)/g;array<W,MAX> r{};for(int j=i+1;j<kdim;j++)r[j]=u*a[j]-v*b[j];return normwide(r);}
// Triangular basis over the localized PID Z_(q). Smaller valuation pivots
// replace larger ones; unit row operations preserve the exact relation module.
struct Module{array<V,MAX> basis{};
 bool has(V r)const{for(int i=0;i<kdim;i++){if(!r[i])continue;if(!basis[i][i]||val(r[i])<val(basis[i][i]))return false;r=elim(r,basis[i],i);}return true;}
 bool insert(V r){r=norm(r);bool changed=false;for(int i=0;i<kdim;i++){if(!r[i])continue;if(!basis[i][i]){basis[i]=r;return true;}if(val(r[i])<val(basis[i][i])){swap(r,basis[i]);changed=true;}r=elim(r,basis[i],i);}return changed;}
};
vector<V>C,T,B,forbid,selected;vector<vector<V>> options;vector<V> candidates;
bool consistent(const Module&M,const vector<V>&extra={}){if(M.has(unit(0)))return false;for(auto &f:forbid)if(M.has(f))return false;for(auto &f:extra)if(M.has(f))return false;return true;}
void dedup(vector<V>&v){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
void printv(const V&v){cout<<"[";for(int i=0;i<kdim;i++)cout<<v[i]<<(i+1==kdim?"]":",");}
void printsolution(const Module&M,const vector<int>&pat){cout<<"FOUND q="<<q<<" profile="<<m<<","<<n<<","<<c<<","<<s<<" blocks=";for(int w:pat){for(int z:words[w].w)cout<<z;cout<<"/";}cout<<"\nrelations:\n";for(int i=0;i<kdim;i++)if(M.basis[i][i]){printv(M.basis[i]);cout<<"\n";}auto out=[&](string l,const vector<V>&v){cout<<l<<":";for(auto &x:v)printv(x);cout<<"\n";};out("A",selected);out("B",B);out("C",C);out("T",T);cout.flush();}
vector<int> currentpat;
bool rowchoice(const Module&M,int start,int remaining);
// Complete one selected row, choosing an uncovered column with few viable equations.
bool complete(const Module&M,int idx,int next,int remaining,const vector<V>&extra){++nodes;const V&x=candidates[idx];int best=-1;vector<V> bestrel;size_t bestcount=SIZE_MAX;
 for(int j=0;j<(int)options.size();j++){
  bool covered=false;vector<V> rel;
  for(auto &y:options[j]){V r=norm(sub(x,y));if(M.has(r)){covered=true;break;}
   if(binary_search(forbid.begin(),forbid.end(),r))continue;
   if(find(extra.begin(),extra.end(),r)!=extra.end())continue;
   rel.push_back(r);
  }
  if(covered)continue;
  dedup(rel);if(rel.empty())return false;
  if(rel.size()<bestcount){best=j;bestcount=rel.size();bestrel=move(rel);if(bestcount==1)break;}
 }
 if(best<0){++rows;selected.push_back(x);bool ok=rowchoice(M,next,remaining-1);if(!ok)selected.pop_back();return ok;}
 for(auto&r:bestrel){Module N=M;bool changed=N.insert(r);assert(changed);++relation_tests;if(!consistent(N,extra))continue;if(complete(N,idx,next,remaining,extra))return true;}
 return false;
}
bool rowchoice(const Module&M,int start,int remaining){if(!remaining){printsolution(M,currentpat);return true;}for(int i=start;i+(remaining-1)<(int)candidates.size();i++){
 vector<V> extra;bool bad=false;for(auto &x:selected){V r=norm(sub(candidates[i],x));if(M.has(r)){bad=true;break;}extra.push_back(r);}if(bad)continue;
 for(int a=0;a<(int)selected.size();a++)for(int b=a+1;b<(int)selected.size();b++)extra.push_back(norm(sub(selected[a],selected[b])));
 if(complete(M,i,i+1,remaining,extra))return true;
 }return false;}
void setupoptions(){options.clear();for(auto&b:B){vector<V>v;for(auto&cc:C)v.push_back(sub(cc,b));for(auto&tt:T)v.push_back(sub(b,tt));dedup(v);options.push_back(move(v));}
 auto it=min_element(options.begin(),options.end(),[](auto&a,auto&b){return a.size()<b.size();});iter_swap(options.begin(),it);candidates.clear();V a=unit(0);for(auto&x:options[0])if(!zero(x)&&x!=a)candidates.push_back(x);selected={V{},a};}
bool selectB(const vector<V>&eligible,int i,int need){if(!need){++grids;setupoptions();Module M;return rowchoice(M,0,m-2);}if((int)eligible.size()-i<need)return false;for(int j=i;j+need<=(int)eligible.size();j++){B.push_back(eligible[j]);if(selectB(eligible,j+1,need-1))return true;B.pop_back();}return false;}
bool checkpattern(const vector<int>&pat){++patterns;if(patterns<=pattern_start||patterns>pattern_end)return false;if(patterns%1000==0)cerr<<"progress pattern="<<patterns<<" grids="<<grids<<" nodes="<<nodes<<" tests="<<relation_tests<<"\n";currentpat=pat;kdim=pat.size();assert(kdim<=MAX);C.clear();T.clear();B.clear();forbid={unit(0)};vector<vector<V>> positions;vector<V> eligible;for(int b=0;b<(int)pat.size();b++){
 auto&w=words[pat[b]];vector<V> pos;for(int i=0;i<(int)w.w.size();i++){V x=unit(0,i);if(b)x[b]=1;pos.push_back(x);if(w.w[i]&1)C.push_back(x);if(w.w[i]&2)T.push_back(x);}for(int i:w.eligible)eligible.push_back(pos[i]);positions.push_back(move(pos));}
 for(int i=0;i<(int)positions.size();i++)for(int j=i+1;j<(int)positions.size();j++)for(auto&a:positions[i])for(auto&b:positions[j])for(int shift=-1;shift<=1;shift++){V x=sub(a,b);x[0]+=shift;forbid.push_back(norm(x));}dedup(forbid);
 assert(C.size()==(size_t)c&&T.size()==(size_t)s&&eligible.size()>=(size_t)n);return selectB(eligible,0,n);}
bool enum_patterns(int first,int cc,int ss,int dd,vector<int>&pat){if(cc==0&&ss==0)return checkpattern(pat);for(int i=first;i<(int)words.size();i++){auto&w=words[i];if(w.c>cc||w.s>ss||w.def>dd)continue;pat.push_back(i);if(enum_patterns(i,cc-w.c,ss-w.s,dd-w.def,pat))return true;pat.pop_back();}return false;}
void enum_words(vector<int>&w,int cc,int ss){if(!w.empty()){vector<int>eligible;for(int i=0;i<(int)w.size();i++)if((i+1<(int)w.size()&&(w[i+1]&1))||(i>0&&(w[i-1]&2)))eligible.push_back(i);int def=cc+ss-eligible.size();if(def<=D)words.push_back({w,cc,ss,def,eligible});
 // Any extension makes at most one old ineligible position eligible (the
 // former last position); every new eligible position costs >=1 label.
 // Thus the final deficiency cannot be below current deficiency minus one.
 if(def>D+1)return;}
 for(int v=1;v<=3;v++)if(cc+bool(v&1)<=c&&ss+bool(v&2)<=s){w.push_back(v);enum_words(w,cc+bool(v&1),ss+bool(v&2));w.pop_back();}}
int main(int argc,char**argv){if(argc<6)return 2;q=atoi(argv[1]);m=atoi(argv[2]);n=atoi(argv[3]);c=atoi(argv[4]);s=atoi(argv[5]);d=c+s;D=m-2;assert(m>=3&&m+n==d+2&&q>d+1&&q>2);for(int i=2;i*i<=q;i++)assert(q%i);if(argc>6)pattern_start=stoull(argv[6]);if(argc>7)pattern_end=stoull(argv[7]);vector<int>w,pat;enum_words(w,0,0);sort(words.begin(),words.end(),[](const Word&a,const Word&b){if(a.w.size()!=b.w.size())return a.w.size()<b.w.size();return a.w<b.w;});cerr<<"words="<<words.size()<<"\n";bool found=enum_patterns(0,c,s,D,pat);cout<<(found?"YES":"NONE")<<" q="<<q<<" m="<<m<<" n="<<n<<" c="<<c<<" s="<<s<<" patterns="<<patterns<<" grids="<<grids<<" nodes="<<nodes<<" relation_tests="<<relation_tests<<"\n";return 0;}

#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;using W=uint64_t;using State=vector<pair<Mask,W>>;
const Mask END=~Mask(0);int n;Mask ALL,S;vector<array<Mask,2>> trans;vector<W> cap,acc;vector<Mask> touched;W best;vector<int> word,bestword;Mask bestS;uint64_t nodes=0,prunes=0;
array<Mask,2> step(Mask H,int a){auto x=Mask(1)<<a;if(H&x)return {H^x,END};Mask lo=H&(x-1),hi=H&~(x-1);if(lo&&hi)return{H^(Mask(1)<<(31-__builtin_clz(lo))),H^(hi&-hi)};if(lo)return{H^(Mask(1)<<(31-__builtin_clz(lo))),END};return{H^(hi&-hi),END};}
W binom(int a,int b){W v=1;for(int i=1;i<=b;i++)v=v*(a-i+1)/i;return v;}
void prep(){ALL=(Mask(1)<<n)-1;trans.resize(size_t(ALL+1)*n);cap.resize(ALL+1);acc.resize(ALL+1);cap[0]=1;for(Mask h=1;h<=ALL;h++)for(int a=0;a<n;a++){auto t=step(h,a);trans[size_t(h)*n+a]=t;cap[h]=max(cap[h],cap[t[0]]+(t[1]==END?0:cap[t[1]]));}}
void update(W v,int d,int a){if(v>best){best=v;bestS=S;bestword=word;if(d<n)bestword[d]=a;cerr<<"NEW "<<n<<" "<<best<<" S="<<S<<" word=";for(int p:bestword)cerr<<p+1<<",";cerr<<"\n";}}
void dfs(const State &st,int depth,Mask used, W upper){++nodes;if(upper<=best){++prunes;return;}
 if(depth>=n-1){W v=0;for(auto [h,w]:st)v+=w;int a=__builtin_ctz(S);update(v,depth,a);return;}
 vector<pair<W,pair<int,State>>> choices;
 for(int a=0;a<n;a++){Mask bit=Mask(1)<<a;if(used&bit)continue;W ub=0;touched.clear();for(auto [h,w]:st){for(Mask q:trans[size_t(h)*n+a]){if(q==END)continue;if(acc[q]==0)touched.push_back(q);acc[q]+=w;ub+=w*cap[q];}}
 if(ub>best){sort(touched.begin(),touched.end());State t;t.reserve(touched.size());for(Mask h:touched)t.push_back({h,acc[h]});choices.push_back({ub,{a,move(t)}});}else ++prunes;
 for(Mask h:touched)acc[h]=0;
 }
 sort(choices.begin(),choices.end(),[](auto&a,auto&b){return a.first>b.first;});
 for(auto &c:choices){int a=c.second.first;word[depth]=a;dfs(c.second.second,depth+1,used|((Mask(1)<<a)&~S),c.first);}
}
int main(int argc,char**argv){n=atoi(argv[1]);assert(n>=3&&n<=20);prep();best=binom(n-1,(n-1)/2);word.assign(n,(n-1)/2);bestword=word;bestS=Mask(1)<<((n-1)/2);
 for(S=1;S<=ALL;S++){int k=__builtin_popcount(S);if(2*k>n)continue;Mask refl=0;for(int i=0;i<n;i++)if(S>>i&1)refl|=Mask(1)<<(n-1-i);if(S>refl)continue;int j=0;for(int i=0;i<n;i++)if(S>>i&1)word[j++]=i;for(int i=k;i<n;i++)word[i]=__builtin_ctz(S);dfs({{ALL^S,1}},k,0,cap[ALL^S]);}
 cout<<"n="<<n<<" max="<<best<<" nodes="<<nodes<<" prunes="<<prunes<<" S="<<bestS<<" word=";for(int a:bestword)cout<<a+1<<",";cout<<"\n";
}

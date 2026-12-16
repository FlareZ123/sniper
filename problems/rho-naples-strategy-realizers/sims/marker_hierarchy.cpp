// Exact fixed-word minimal-strategy optimizer using A100 marker states,
// permanent-gap quotient, ternary adaptive caps and shared-block canonical caps.
// Build: g++ -O3 -std=c++17 marker_exact.cpp -o marker_exact
// Usage: marker_exact n [block=3] [small=8]
#define main canonical_action_main
#include "canonical_hierarchy.cpp"
#undef main

using Packed=__uint128_t;
struct Marked{Mask H;Packed D;bool operator<(const Marked&o)const{return H<o.H||(H==o.H&&D<o.D);}bool operator==(const Marked&o)const{return H==o.H&&D==o.D;}};
using MState=vector<pair<Marked,W>>;
int marker(Packed D,int z){return int((D>>(5*z))&31);}
Packed put(Packed D,int z,int v){return (D&~(Packed(31)<<(5*z)))|(Packed(v)<<(5*z));}
vector<Marked> transitions(Marked S,int a){vector<Marked> T;for(Mask G:children(S.H,a)){if(G==UINT32_MAX)continue;int z=low(S.H^G),d=marker(S.D,z);if(d>=min(z,a)+1)continue;Packed D=put(S.D,z,0);Mask tail=G&~(bit(z)-1);if(tail){int s=low(tail),x=marker(D,s);if(x&&x<=a+1)x=z+1;D=put(D,s,max({x,d,z<a?z+1:0}));}T.push_back({G,D});}return T;}

// A ternary gap word is stored with two bits per letter and a length sentinel.
using CK=uint64_t;
struct CCaps{uint32_t val;vector<uint32_t> one,left;};
unordered_map<CK,CCaps> cc;
CK color_key(const vector<int>&C){CK k=CK(1)<<(2*C.size());for(size_t i=0;i<C.size();++i)k|=CK(C[i])<<(2*i);return k;}
vector<int> delete_color(const vector<int>&C,int j,bool left){int m=C.size();if(m==0)return {};vector<int>T;if(j==0){T.assign(C.begin()+1,C.end());return T;}if(j==m){T.assign(C.begin(),C.end()-1);return T;}T.assign(C.begin(),C.begin()+j-1);T.push_back(left||C[j]!=2?1:2);T.insert(T.end(),C.begin()+j+1,C.end());return T;}
const CCaps& color_caps(const vector<int>&C){CK k=color_key(C);auto it=cc.find(k);if(it!=cc.end())return it->second;int m=C.size();CCaps ans;ans.val=0;ans.one.resize(m+1);ans.left.resize(m);if(!m){ans.val=ans.one[0]=1;}else{
 for(int j=0;j<=m;++j){ans.one[j]=color_caps(delete_color(C,j,false)).val;ans.val=max(ans.val,ans.one[j]);}
 for(int j=0;j<m;++j)if(C[j]){ans.left[j]=color_caps(delete_color(C,j,true)).val;ans.val=max(ans.val,ans.left[j]+(C[j]==1?ans.one[j+1]:0));}}
 return cc.emplace(k,move(ans)).first->second;}
vector<int> color_word(Marked S){vector<int>C;int l=-1;Mask H=S.H;while(H){int r=low(H);H&=H-1;if(l>=0)C.push_back(r==l+1?0:marker(S.D,r)==r?2:1);l=r;}return C;}

// Fixed-word conditional canonical caps are valid upper bounds on minimal
// counts. Tighten them by the marker-specific ternary adaptive cap.
void bound_ranges(const MState&S,array<int64_t,33>&D,int h){for(auto [X,w]:S){auto C=color_word(X);auto &A=color_caps(C);auto &B=choices[h][pattern(X.H)];int l=-1,j=0,k=0;Mask H=X.H;while(H){int r=low(H);H&=H-1;int d=marker(X.D,r);if(l<0){range_add(D,d,r,w*min(A.one[j],B[k]));}else{if(l+1<r){++k;uint32_t v=A.left[j-1];range_add(D,l+1,min(r-1,d-1),w*min(v,B[k]));range_add(D,max(l+1,d),r-1,w*min(v+A.one[j],B[k]));}++k;range_add(D,r,r,w*min(A.one[j],B[k]));}l=r;++j;}range_add(D,l+1,n-1,w*min(A.one[j-1],B[k]));}}

MState aggregate(MState T){sort(T.begin(),T.end(),[](auto&a,auto&b){return a.first<b.first;});MState A;for(auto &p:T){if(!A.empty()&&A.back().first==p.first)A.back().second+=p.second;else A.push_back(p);}return A;}
MState marker_advance(const MState&S,int a){MState T;T.reserve(2*S.size());for(auto [X,w]:S)for(Marked Y:transitions(X,a))T.push_back({Y,w});return aggregate(move(T));}

pair<string,W> marked_key(const MState&S,Mask U){Mask M=0;for(auto [X,w]:S){Mask H=X.H;while(H){int r=low(H),d=marker(X.D,r);H&=H-1;if(d)M|=bit(d-1);}}
 array<int,32> f{};int k=0,l=-1;Mask V=U;while(V){int r=low(V);V&=V-1;if(l>=0&&r>l+1){Mask below=M&(bit(r-1)-bit(l+1));if(below){++k;while(below){int t=low(below);below&=below-1;f[t]=k;}}f[r-1]=++k;}f[r]=++k;l=r;}MState T;T.reserve(S.size());for(auto [X,w]:S){Marked Y{0,0};Mask H=X.H;while(H){int r=low(H),d=marker(X.D,r);H&=H-1;int rr=f[r]-1;Y.H|=bit(rr);Y.D=put(Y.D,rr,d?f[d-1]:0);}T.push_back({Y,w});}T=aggregate(move(T));W g=0;for(auto [X,w]:T)g=gcd(g,w);string K;varint(K,k);for(auto [X,w]:T){varint(K,X.H);varint(K,W(X.D));varint(K,W(X.D>>64));varint(K,w/g);}return {move(K),g};}

void marker_record(W val,int d,int p){if(val<=best)return;best=val;bestword=pref;bestword[d]=p;for(int j=d+1;j<n;++j)bestword[j]=n-1;cerr<<"NEW MIN n="<<n<<" best="<<best<<" nodes="<<nodes<<" word=";for(int x:bestword)cerr<<x+1<<",";cerr<<"\n";}
W marker_dfs(const MState&S,int d,W upper){uint64_t begin=++nodes;++depthNodes[d];if(S.empty()){++pruned;return 0;}if(upper<=best){++pruned;return upper;}if((nodes&((1<<18)-1))==0)cerr<<"marker progress n="<<n<<" nodes="<<nodes<<" best="<<best<<" cache="<<seen.size()<<" hits="<<cached<<" colors="<<cc.size()<<" evictions="<<evictions<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 int h=n-d;Mask U=0;for(auto [X,w]:S)U|=X.H;
 if(h==1){W total=0;for(auto [X,w]:S)total+=w;marker_record(total,d,n-1);return total;}
 if(h==2){++leaves;W total=0,ans=0;array<int64_t,33>D{};for(auto [X,w]:S){total+=w;int l=low(X.H),r=high(X.H),x=marker(X.D,l),y=marker(X.D,r);if(x){D[0]-=w;D[x]+=w;}range_add(D,max(l+1,y),r-1,w);}int64_t v=0;for(int a=0;a<n;++a){v+=D[a];assert(int64_t(total)+v>=0);ans=max(ans,total+v);marker_record(total+v,d,a);}return ans;}
 bool memo=S.size()<=64;string K;W g=1;if(memo){auto z=marked_key(S,U);K=move(z.first);g=z.second;auto it=seen.find(K);if(it!=seen.end()){upper=min(upper,it->second*g);if(upper<=best){++cached;return upper;}}}
 array<int64_t,33>D{};bound_ranges(S,D,h);vector<pair<W,int>> candidates;int64_t v=0;int mn=low(U),mx=high(U);for(int a=0;a<n;++a){v+=D[a];assert(v>=0);if(a<mn||a>mx)continue;if(!(U&bit(a))&&a<mx&&!(U&bit(a+1)))continue;candidates.emplace_back(min(W(v),upper),a);}sort(candidates.rbegin(),candidates.rend());
 W ans=0;for(auto [bound,a]:candidates){if(bound<=best){++pruned;ans=max(ans,bound);continue;}pref[d]=a;ans=max(ans,marker_dfs(marker_advance(S,a),d+1,bound));}
 if(memo&&nodes-begin>=3){W bound=ans/g;auto it=seen.find(K);if(it!=seen.end())it->second=min(it->second,bound);else{if(cacheBytes+K.size()+80>=MAXCACHE){seen.clear();cacheBytes=0;++evictions;}cacheBytes+=K.size()+80;seen.emplace(move(K),bound);}}
 assert(ans<=best);return ans;
}
W literal_marker_count(const vector<int>&word){MState S{{{ALL,0},1}};for(int a:word){if(S.empty())return 0;S=marker_advance(S,a);}W ans=0;for(auto [X,w]:S){assert(X.H==0&&X.D==0);ans+=w;}return ans;}
int main(int argc,char**argv){assert(argc>=2);n=atoi(argv[1]);assert(n>=3&&n<=25);start=chrono::steady_clock::now();prepare();if(argc>=3)BLOCK=atoi(argv[2]);if(argc>=4)SMALL=atoi(argv[3]);assert(BLOCK>=1&&SMALL>=1);prepare_block();pref.assign(n,0);seed();if(argc==5){string s=argv[4];vector<int>w;size_t p=0;while(p<s.size()){size_t q=s.find(',',p);w.push_back(stoi(s.substr(p,q==string::npos?q:q-p))-1);if(q==string::npos)break;p=q+1;}assert(int(w.size())==n);for(int a:w)assert(0<=a&&a<n);W c=literal_marker_count(w);if(c>best){best=c;bestword=w;}}assert(literal_marker_count(bestword)==best);cerr<<"marker seed n="<<n<<" best="<<best<<" word=";for(int x:bestword)cerr<<x+1<<",";cerr<<"\n";W upper=marker_dfs(MState{{{ALL,0},1}},0,blockCap[ALL]);assert(upper==best&&literal_marker_count(bestword)==best);for(int i=0;i<n;++i)cerr<<"d="<<i<<" nodes="<<depthNodes[i]<<"\n";cout<<"n="<<n<<" minmax="<<best<<" upper="<<upper<<" nodes="<<nodes<<" pruned="<<pruned<<" cache="<<seen.size()<<" hits="<<cached<<" colors="<<cc.size()<<" evictions="<<evictions<<" leaves="<<leaves<<" word=";for(int x:bestword)cout<<x+1<<",";cout<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";return 0;}

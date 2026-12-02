#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
using M=array<U,5>;
struct Word {U mask=0; array<int,64> val{}; bool reduce(U x) const {x&=mask;int stack[64],n=0;while(x){int i=__builtin_ctzll(x);x&=x-1;int a=val[i];if(n&&stack[n-1]==a)--n;else stack[n++]=a;}return n==0;}};
struct Face{vector<int> ids;vector<Word> words,heights;};
struct Group{int f,g,n;vector<int> ids;vector<pair<U,U>> masks;};
array<array<int,3>,36> labels;
vector<array<int,9>> heights;
int mate(int x){return x>=0?2-x:-3-x;}
int letter(int x,int y,const array<int,9>&h){int u=abs(x),v=abs(y),k=h[u+3*v];bool a=x<0&&h[u-1+3*v]!=k,b=y<0&&h[u+3*(v-1)]!=k;return a!=b?k:-1;}
void prep(){int a[6]={-2,-2,-2,-1,-1,-1},b[6]={-1,0,1,-2,0,2};for(int t=0;t<6;t++)for(int c=0;c<3;c++)for(int s=0;s<2;s++)for(int j=0;j<3;j++)labels[6*t+2*c+s][j]=c==j?b[t]:a[t];array<int,9>h{};function<void(int)>rec=[&](int i){if(i==9){heights.push_back(h);return;}int lo=0,hi=9;if(i%3){lo=max(lo,h[i-1]);hi=min(hi,h[i-1]+1);}if(i>=3){lo=max(lo,h[i-3]);hi=min(hi,h[i-3]+1);}for(h[i]=lo;h[i]<=hi;h[i]++)rec(i+1);};rec(1);assert(heights.size()==82);}
Word build(const vector<int>&ids,const vector<int>&lab,int which,const array<int,9>*h=nullptr){Word w;int k=0;for(int id:ids){auto z=labels[lab[id]];int s=lab[id]%2;int v=-1;if(which<3){int x=z[which];if(x<0)v=s==0?-x:3+x;}else{int i=which==3?0:which==4?0:1;int j=which==3?1:2;int x=z[i],y=z[j];if(h){if(s){x=mate(x);y=mate(y);}v=letter(x,y,*h);}else if((x<0)!=(y<0)){v=abs(x)+abs(y);if(s)v=5-v;}}if(v>=0){w.mask|=U(1)<<k;w.val[k]=v;}k++;}return w;}
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);prep();long long cases=0,alloc=0,ordinary=0,height=0;int nt,nf,ng;while(cin>>nt>>nf>>ng){++cases;assert(nf==5&&nt<=64);vector<int>lab(nt),fixed(nt);for(int&x:lab)cin>>x;for(int&x:fixed)cin>>x;array<Face,5>faces;array<array<int,64>,5>pos;M selected{};for(int f=0;f<nf;f++){int n;cin>>n;assert(n<=64);auto&v=faces[f];v.ids.resize(n);pos[f].fill(-1);for(int k=0;k<n;k++){int id;cin>>id;v.ids[k]=id;pos[f][id]=k;if(fixed[id]==f)selected[f]|=U(1)<<k;}for(int k=0;k<6;k++)v.words.push_back(build(v.ids,lab,k));for(int k=3;k<6;k++)for(auto&h:heights)v.heights.push_back(build(v.ids,lab,k,&h));}
 vector<Group>gs(ng);long long raw=1;for(auto&g:gs){int m;cin>>g.f>>g.g>>g.n>>m;g.ids.resize(m);for(int&x:g.ids)cin>>x;function<void(int,int,U,U)> gen=[&](int i,int n,U a,U b){if(n<0||n>m-i)return;if(i==m){g.masks.emplace_back(a,b);return;}int id=g.ids[i];assert(pos[g.f][id]>=0&&pos[g.g][id]>=0);gen(i+1,n-1,a|(U(1)<<pos[g.f][id]),b);gen(i+1,n,a,b|(U(1)<<pos[g.g][id]));};gen(0,g.n,0,0);assert(!g.masks.empty());raw*=g.masks.size();}
 // Test fixed/variable face words only when all groups touching the face have been assigned.
 alloc+=raw;sort(gs.begin(),gs.end(),[](auto&a,auto&b){return a.masks.size()<b.masks.size();});array<int,5>last;last.fill(-1);for(int i=0;i<ng;i++)last[gs[i].f]=last[gs[i].g]=i;array<vector<int>,65>finish;for(int f=0;f<nf;f++)finish[last[f]+1].push_back(f);
 auto check=[&](int step){for(int f:finish[step])for(auto&w:faces[f].words)if(!w.reduce(selected[f]))return false;return true;};
 if(!check(0))continue;
 function<void(int)>visit=[&](int i){if(i==ng){ordinary++;for(int f=0;f<nf;f++)for(auto&w:faces[f].heights)if(!w.reduce(selected[f]))return;height++;cout<<cases;for(int f=0;f<nf;f++){cout<<" |";for(int k=0;k<(int)faces[f].ids.size();k++)if(selected[f]>>k&1)cout<<' '<<lab[faces[f].ids[k]];}cout<<'\n';return;}auto&g=gs[i];U a=selected[g.f],b=selected[g.g];for(auto [x,y]:g.masks){selected[g.f]=a|x;selected[g.g]=b|y;if(check(i+1))visit(i+1);}selected[g.f]=a;selected[g.g]=b;};visit(0);
 if(cases%2000==0)cerr<<"cases "<<cases<<" alloc "<<alloc<<" ordinary "<<ordinary<<" height "<<height<<'\n';}
 cerr<<"FINAL cases "<<cases<<" alloc "<<alloc<<" ordinary "<<ordinary<<" height "<<height<<'\n';assert(cases==24440 && alloc==103696575 && ordinary==5297171 && height==43905);}

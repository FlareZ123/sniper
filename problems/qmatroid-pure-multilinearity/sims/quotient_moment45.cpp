// Exact enumeration for the binary AU(3,7), width-eight quotient moment.
// g++ -O3 -std=c++17 quotient_moment45.cpp -o check && ./check
#include <bits/stdc++.h>
using namespace std; using M=uint16_t; using S=array<M,16>;
constexpr M I=0x8421; bool inv[65536]; M inverse_[65536]; vector<M> gl;
int ev(M a,int v){int x=0;for(int i=0;i<4;i++)if(v>>i&1)x^=(a>>(4*i))&15;return x;}
M mul(M a,M b){M c=0;for(int i=0;i<4;i++)c|=ev(a,(b>>(4*i))&15)<<(4*i);return c;}
M tr(M a){M r=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(a>>(4*i+j)&1)r|=1<<(4*j+i);return r;}
S span(M a,M b,M c,M d){S s;for(int i=0;i<16;i++)s[i]=(i&1?a:0)^(i&2?b:0)^(i&4?c:0)^(i&8?d:0);return s;}
S sorted(S s){sort(s.begin(),s.end());return s;}
void init(){for(int a=0;a<65536;a++){int mask=0;for(int x=0;x<16;x++)mask|=1<<ev(a,x);if(mask==65535){inv[a]=1;gl.push_back(a);M ai=0;for(int i=0;i<4;i++)for(int x=0;x<16;x++)if(ev(a,x)==1<<i)ai|=x<<(4*i);inverse_[a]=ai;assert(mul(a,ai)==I);}}assert(gl.size()==20160);}
vector<S> classes(){vector<M> heads;vector<bool> seen(65536);for(M a:gl)if(inv[a^I]&&!seen[a]){heads.push_back(a);for(M g:gl)seen[mul(mul(g,a),inverse_[g])]=1;}assert(heads.size()==5);
set<S> all;for(M a:heads){vector<M> pool;for(M b:gl)if(inv[b^I]&&inv[b^a]&&inv[b^a^I])pool.push_back(b);set<S> local;for(M b:pool){if(b>=(b^a)||b>=(b^I)||b>=(b^a^I))continue;array<M,8> t={0,I,a,M(I^a),b,M(I^b),M(a^b),M(I^a^b)};for(M c:pool){bool good=true;for(M z:t)if(c>(c^z)){good=false;break;}if(!good)continue;for(int j=4;j<8;j++)if(!inv[c^t[j]]){good=false;break;}if(!good)continue;auto s=sorted(span(I,a,b,c));assert(s[0]==0&&adjacent_find(s.begin(),s.end())==s.end());for(int j=1;j<16;j++)assert(inv[s[j]]);local.insert(s);all.insert(s);}}cout<<"head "<<a<<": "<<local.size()<<"\n";}assert(all.size()==324);
vector<S> reps;while(!all.empty()){S s=*all.begin();int erased=0;reps.push_back(s);for(M a:s)if(a){S t;for(int i=0;i<16;i++)t[i]=mul(s[i],inverse_[a]);for(M g:gl){S z;for(int i=0;i<16;i++)z[i]=mul(mul(g,t[i]),inverse_[g]);erased+=all.erase(sorted(z));}}cout<<"class "<<reps.size()-1<<" erased "<<erased<<"\n";}assert(reps.size()==3);return reps;}
S label(S s){S t{};int n=1;auto add=[&](M a){assert(n<16);for(int i=0;i<n;i++)t[n+i]=t[i]^a;n*=2;};add(I);for(M a:s)if(find(t.begin(),t.begin()+n,a)==t.begin()+n)add(a);assert(n==16&&sorted(t)==s);return t;}
bool field(S s){for(M a:s)for(M b:s)if(mul(a,b)!=mul(b,a)||!binary_search(s.begin(),s.end(),mul(a,b)))return false;return true;}
// Enumerate 4-subspaces of F2^8 in reduced echelon form, with least-bit pivots.
void subspaces(int depth,int prev,array<int,16>& t,const array<int,256>& w,
               vector<array<int,16>>& holes,vector<array<int,16>>& singles,int& mixed,int& total){
 if(depth==4){total++;int sum=0;array<int,4> hist{};for(int x:t)if(x){sum+=w[x];hist[w[x]]++;}if(sum>15)return;
  auto s=t;sort(s.begin(),s.end());if(hist[0]==15)holes.push_back(s);else if(hist[1]==15)singles.push_back(s);else{assert((hist==array<int,4>{8,3,0,4}));mixed++;}return;}
 for(int p=prev+1;p<=4+depth;p++){bool ok=true;for(int i=0;i<(1<<depth);i++)if(t[i]>>p&1){ok=false;break;}if(!ok)continue;
  for(int tail=0;tail<(1<<(7-p));tail++){int v=(1<<p)|(tail<<(p+1));for(int i=0;i<(1<<depth);i++)t[i+(1<<depth)]=t[i]^v;subspaces(depth+1,p,t,w,holes,singles,mixed,total);}}
}
void finish(const array<int,256>& w){
 vector<array<int,16>> holes,singles;array<int,16> t{};int mixed=0,total=0;subspaces(0,-1,t,w,holes,singles,mixed,total);
 assert(total==200787&&holes.size()==2&&singles.size()==10&&mixed==300);cout<<"4-spaces "<<total<<" holes "<<holes.size()<<" singles "<<singles.size()<<" mixed "<<mixed<<"\n";
 auto h0=holes[0],h1=holes[1]; // sorted nonzero vector lists need not be a linear parameterization.
 // Choose an actual linear basis of each hole space and enumerate in binary coefficient order.
 auto linear=[](array<int,16> s){array<int,16> t{};int n=1;for(int a:s)if(find(t.begin(),t.begin()+n,a)==t.begin()+n){for(int i=0;i<n;i++)t[n+i]=t[i]^a;n*=2;}assert(n==16);return t;};
 h0=linear(h0);h1=linear(h1);array<int,256> xy;xy.fill(-1);for(int u=0;u<16;u++)for(int v=0;v<16;v++){int z=h0[u]^h1[v];assert(xy[z]==-1);xy[z]=u+16*v;}
 for(int z=1;z<256;z++)assert((w[z]==0)==((xy[z]&15)==0||(xy[z]>>4)==0));
 vector<M> graphs;for(auto S:singles){M m=0;for(int k=0;k<4;k++){int u=1<<k;bool ok=false;for(int a:S)if((xy[a]&15)==u){assert(!ok);m|=(xy[a]>>4)<<(4*k);ok=true;}assert(ok);}for(int a:S)assert(ev(m,xy[a]&15)==xy[a]>>4);assert(inv[m]);graphs.push_back(m);}
 assert(set<M>(graphs.begin(),graphs.end()).size()==10);cout<<"graphs";for(M g:graphs)cout<<" "<<g;cout<<"\n";
 int disjoint=0,tuples=0,pass=0;for(int mask=0;mask<(1<<10);mask++)if(__builtin_popcount(mask)==5){vector<M>s;for(int i=0;i<10;i++)if(mask>>i&1)s.push_back(graphs[i]);bool ok=true;for(int i=0;i<5;i++)for(int j=0;j<i;j++)if(!inv[s[i]^s[j]])ok=false;if(!ok)continue;disjoint++;cout<<"disjoint five";for(M g:s)cout<<" "<<g;cout<<"\n";sort(s.begin(),s.end());do{tuples++;M m0i=inverse_[s[0]];M r=mul(m0i,s[1]),r2=mul(m0i,s[2]);M bi=r^r2;assert(inv[bi]);M b=inverse_[bi],a=mul(b,r);if(!inv[b^I])continue;M ci=inverse_[b^I];if(mul(ci,a)==mul(m0i,s[3])&&mul(ci,a^I)==mul(m0i,s[4]))pass++;}while(next_permutation(s.begin(),s.end()));}
 cout<<"disjoint sets "<<disjoint<<", ordered tuples "<<tuples<<", Fano solutions "<<pass<<"\n";assert(disjoint==2&&tuples==240&&pass==0);
}
int main(){init();auto reps=classes();assert(!field(reps[0])&&!field(reps[1])&&field(reps[2]));set<int> planes;for(int p=1;p<16;p++)for(int s=p+1;s<16;s++)planes.insert((1<<p)|(1<<s)|(1<<(p^s)));assert(planes.size()==35);vector<pair<int,int>> pp;for(int m:planes){int p=__builtin_ctz(m),s=__builtin_ctz(m^(1<<p));pp.push_back({p,s});}
vector<M> heads;for(M a:gl)if(inv[a^I])heads.push_back(a);array<int,3> counts{},best{999,999,999},surv{};
for(int k=0;k<3;k++){S V=label(reps[k]);cout<<"V "<<k<<" basis "<<V[1]<<" "<<V[2]<<" "<<V[4]<<" "<<V[8]<<"\n";array<M,35> R;for(int j=0;j<35;j++)R[j]=mul(V[pp[j].second],inverse_[V[pp[j].first]]);
for(M a:heads)for(M b:heads){if(!inv[a^b]||!inv[a^b^I])continue;M c=mul(inverse_[tr(V[8])],tr(V[1])^mul(tr(V[2]),a)^mul(tr(V[4]),b));S D=span(I,a,b,c);bool good=true;for(int p=1;p<16;p++)if(!inv[D[p]]){good=false;break;}if(!good)continue;counts[k]++;assert((tr(V[1])^mul(tr(V[2]),a)^mul(tr(V[4]),b)^mul(tr(V[8]),c))==0);
M da=mul(inverse_[tr(c)],tr(a)),db=mul(inverse_[tr(c)],tr(b));array<int,6> hist{};array<int,35> incidence{};array<int,256> weights{};
for(int x=1;x<256;x++){int u=x&15,v=x>>4,w=ev(da,u)^ev(db,v);assert((ev(tr(a),u)^ev(tr(b),v)^ev(tr(c),w))==0);int f[16];for(int p=0;p<16;p++)f[p]=(p&2?u:0)^(p&4?v:0)^(p&8?w:0);int num=0;for(int j=0;j<35;j++)if(ev(R[j],f[pp[j].first])==f[pp[j].second]){num++;incidence[j]++;}assert(num<=5);hist[num]++;weights[x]=num;}
for(int j:incidence)assert(j==15);int left=105,sum=0;for(int i=0;i<6;i++){int take=min(hist[i],left);sum+=take*i;left-=take;}assert(left==0);best[k]=min(best[k],sum);if(sum<=105){surv[k]++;cout<<"survivor "<<k<<" "<<a<<" "<<b<<" "<<c<<" minsum "<<sum<<" hist";for(int h:hist)cout<<" "<<h;cout<<"\n";assert(k==2&&a==55880&&b==42948&&c==19506);assert((hist==array<int,6>{30,75,0,150,0,0}));finish(weights);}}
cout<<"class "<<k<<" quotients "<<counts[k]<<" minsum "<<best[k]<<" survivors "<<surv[k]<<"\n";}
assert((counts==array<int,3>{2713,1023,2723}));assert((best==array<int,3>{120,136,75}));assert((surv==array<int,3>{0,0,1}));cout<<"PASS\n";}

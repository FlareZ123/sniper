// Exact common-GF(16) scalar shortened-pencil exclusion for binary AU(3,7), width 8.
// C++17, assertions enabled.
#include <bits/stdc++.h>
using namespace std; const int N=16,MOD=19;
int M[N][N],I[N],tr[N];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&N)a^=MOD;}return c;}
using V=array<int,3>;
V scale(V a,int x){for(int&v:a)v=M[v][x];return a;}
int key(V a){return a[0]|a[1]<<4|a[2]<<8;}
V unpack(int a){return {a&15,(a>>4)&15,(a>>8)&15};}
V canon(V a){for(int x:a)if(x)return scale(a,I[x]);return a;}
int dot(V a,V b){return M[a[0]][b[0]]^M[a[1]][b[1]]^M[a[2]][b[2]];}
set<int> ratio_set(int e){set<int>r;for(int p:{1,e,e^1})for(int s:{1,e,e^1})r.insert(M[p][I[s]]);return r;}
vector<V> forbidden(set<int> const&R){set<int>L;for(int p=1;p<N;p++)for(int s=p+1;s<N;s++)if(!R.count(M[p][I[s]])){V v{};for(int j=0;j<3;j++)v[j]=((p>>(j+1)&1)?s:0)^((s>>(j+1)&1)?p:0);assert(key(v));L.insert(key(canon(v)));}vector<V> out;for(int a:L)out.push_back(unpack(a));return out;}
int coeff(V l,int t){int bits=0;for(int j=0;j<3;j++)for(int b=0;b<4;b++)if(tr[M[t][M[l[j]][1<<b]]])bits|=1<<(4*j+b);return bits;}
int affine(vector<int>const&rows){int piv[12]={},rnk=0;for(int r:rows){while(r>1){int b=31-__builtin_clz((unsigned)r);if(piv[b-1])r^=piv[b-1];else{piv[b-1]=r;++rnk;r=0;break;}}if(r==1)return -1;}return rnk;}
int brank(vector<int>const&a){int r=0,bs[8]={};for(int x:a)while(x){int i=31-__builtin_clz((unsigned)x);if(bs[i])x^=bs[i];else{bs[i]=x;r++;break;}}return r;}
int eval(V a,int p){int y=0;for(int i=0;i<3;i++)if(p>>(i+1)&1)y^=a[i];return y;}
void trace_test(){for(int a=0;a<N;a++)for(int b=0;b<N;b++){M[a][b]=mul(a,b);if(M[a][b]==1){assert(!I[a]);I[a]=b;}}for(int a=1;a<N;a++)assert(I[a]);for(int a=0;a<N;a++){int x=a,t=a;for(int i=1;i<4;i++){x=M[x][x];t^=x;}assert(t<=1);tr[a]=t;}
vector<V> points;for(int k=1;k<4096;k++){auto v=unpack(k);if(canon(v)==v)points.push_back(v);}assert(points.size()==273);
set<set<int>> seen;vector<vector<V>> goodsets;
for(int e=2;e<N;e++){auto R=ratio_set(e);if(!seen.insert(R).second)continue;auto L=forbidden(R);vector<V>good;for(auto a:points){bool g=true;for(auto l:L)if(!dot(l,a)){g=false;break;}if(g)good.push_back(a);}goodsets.push_back(good);
int feasible=0,inconsistent=0,diag=0;for(auto f0:good)for(auto f1:good){vector<int>rows;for(auto l:L){int a=dot(l,f0),b=dot(l,f1);assert(a&&b);int t=M[a][M[I[b]][I[b]]];rows.push_back((coeff(l,t)<<1)|1);}int r=affine(rows);if(f0!=f1){assert(r<0);inconsistent++;}else{assert(r==9);++diag;feasible+=1<<(12-r);}}
cout<<"E="<<e<<" ratio_count="<<R.size()<<" forbidden_lines="<<L.size()<<" good="<<good.size()<<" distinct_inconsistent="<<inconsistent<<" diagonal_rank9="<<diag<<" solutions="<<feasible<<"\n";}
assert(seen.size()==3);auto R0=ratio_set(2),R1=ratio_set(4),R2=ratio_set(6);assert(R0.size()==7&&R1.size()==7&&R2.size()==3);set<int> overlap;set_intersection(R0.begin(),R0.end(),R2.begin(),R2.end(),inserter(overlap,overlap.end()));assert(overlap==set<int>{1});
vector<V>scattered;for(auto a:points){bool g=true;for(int p=1;p<N&&g;p++)for(int s=p+1;s<N;s++)if(M[s][eval(a,p)]==M[p][eval(a,s)]){g=false;break;}if(g)scattered.push_back(a);}assert((scattered==vector<V>{{1,7,12},{1,6,15}}||scattered==vector<V>{{1,6,15},{1,7,12}}));
// One fixed binary independent bottom triple (1,2,4) already suffices.
for(auto a:scattered){int p=1,s=2,t=4;int l1=M[s][eval(a,t)]^M[t][eval(a,s)],l2=M[p][eval(a,t)]^M[t][eval(a,p)],l3=M[p][eval(a,s)]^M[s][eval(a,p)];assert(l1&&l2&&l3);vector<int>v;for(int l:{l1,l2,l3}){v.push_back(l);v.push_back(l<<4);v.push_back(M[l][2]|(M[l][4]<<4));}assert(brank(v)==8);cout<<"alpha="<<a[0]<<","<<a[1]<<","<<a[2]<<" lambda="<<l1<<","<<l2<<","<<l3<<" shift_rank=8\n";}
}

V add(V a,V b){for(int i=0;i<3;i++)a[i]^=b[i];return a;}
int scale2(int v,int a){return M[v&15][a]|(M[v>>4][a]<<4);}
int vec_eval(V a,V b,int p){return eval(a,p)|(eval(b,p)<<4);}
struct Triple{int p,s,t;array<uint16_t,65536> quotient;int rank;Triple(int p,int s,int t):p(p),s(s),t(t){int piv[16]={};rank=0;for(int y:{1,16,2|(4<<4)})for(int z:{scale2(y,s)|(scale2(y,t)<<8),scale2(y,p),scale2(y,p)<<8}){while(z){int i=31-__builtin_clz((unsigned)z);if(piv[i])z^=piv[i];else{piv[i]=z;rank++;break;}}}for(int x=0;x<65536;x++){int z=x;for(int i=15;i>=0;i--)if(piv[i]&&(z>>i&1))z^=piv[i];quotient[x]=z;}}
 void badmask(int v,int z,int delta,vector<bool>&bad)const{fill(bad.begin(),bad.end(),false);auto mark=[&](int u,int w){bad[quotient[u|(w<<8)]]=true;};
  // U=u+theta*v and V=w+theta*z. Either U=0, or V=rU.
  if(!v)for(int w=0;w<256;w++)mark(0,w);
  for(int a=0;a<16;a++)if(scale2(v,a)==z)for(int u=0;u<256;u++)mark(u,scale2(u,a));
  for(int a=0;a<16;a++)for(int b=1;b<16;b++){int u=scale2(z^scale2(v,a^b),I[b]);int w=scale2(u,a)^scale2(v,M[b][delta]);mark(u,w);}
 }
 bool fails(array<uint8_t,16> const&h,vector<bool>const&bad)const{return bad[quotient[(scale2(h[p],s)^scale2(h[s],p))|((scale2(h[p],t)^scale2(h[t],p))<<8)]];}
};
void glue_test(){fill(I,I+N,0);for(int a=0;a<N;a++)for(int b=0;b<N;b++){M[a][b]=mul(a,b);if(M[a][b]==1){assert(!I[a]);I[a]=b;}}for(int a=1;a<N;a++)assert(I[a]);int delta=-1;for(int a=0;a<N;a++){int x=a,t=a;for(int i=1;i<4;i++){x=M[x][x];t^=x;}assert(t<=1);tr[a]=t;if(t&&delta<0)delta=a;}assert(delta>=0);cout<<"theta norm="<<delta<<"\n";
vector<V> points;for(int k=1;k<4096;k++){auto v=unpack(k);if(canon(v)==v)points.push_back(v);}vector<pair<int,int>> S;for(int i=1;i<8;i++)S.push_back({(i&1?1:0)^(i&4?2:0),(i&2?1:0)^(i&4?4:0)});vector<vector<V>> good;vector<vector<bool>> member;
for(auto[a,b]:S){set<int> E;for(auto[c,d]:S)E.insert(M[a][d]^M[b][c]);assert(E.size()==4);set<int>R;for(int p:E)if(p)for(int s:E)if(s)R.insert(M[p][I[s]]);auto L=forbidden(R);vector<V>g;vector<bool>mem(4096);for(auto f:points){bool ok=true;for(auto l:L)if(!dot(l,f)){ok=false;break;}if(ok){g.push_back(f);mem[key(f)]=true;}}good.push_back(g);member.push_back(mem);}
vector<pair<V,V>> sols;long long parallel=0,ind=0;
for(auto a:good[1])for(auto b0:good[0])for(int c=1;c<N;c++){auto b=scale(b0,c);bool ok=true;for(int i=0;i<7;i++){auto[x,y]=S[i];if(!member[i][key(canon(add(scale(a,y),scale(b,x))))]){ok=false;break;}}if(ok){if(canon(a)==canon(b))parallel++;else{ind++;sols.push_back({a,b});}}}assert(parallel==20&&ind==30);cout<<"function pairs proportional="<<parallel<<" independent="<<ind<<"\n";
// Proportional pairs reduce to the scattered cancellation, so only 30 independent projective pairs remain.
vector<Triple> triples;for(int p=1;p<N;p++)for(int s=p+1;s<N;s++)if(s<(p^s))for(int t=s+1;t<N;t++)if(t!=(p^s)&&t<(t^p)&&t<(t^s)&&t<(t^p^s))triples.emplace_back(p,s,t);assert(triples.size()==15);
vector<int> shift{0};for(auto[x,y]:S)shift.push_back(x|(y<<4));vector<int> reps;for(int x=0;x<256;x++){int mn=256;for(int y:shift)mn=min(mn,x^y);if(x==mn)reps.push_back(x);}assert(reps.size()==32);
vector<array<uint8_t,16>> lifts;for(int a:reps)for(int b:reps)for(int c:reps){array<uint8_t,16> h{};for(int p=0;p<16;p++)h[p]=((p&2)?a:0)^((p&4)?b:0)^((p&8)?c:0);lifts.push_back(h);}assert(lifts.size()==32768);
vector<vector<bool>> bad(15,vector<bool>(65536));long long leaves=0;array<uint64_t,15> prefix{};
for(auto[a0,b0]:sols)for(int k=1;k<16;k++){auto a=scale(a0,k),b=scale(b0,k);array<int,16> g{};for(int p=0;p<16;p++)g[p]=vec_eval(a,b,p);
 for(int j=0;j<15;j++){auto const&T=triples[j];int v=scale2(g[T.p],T.s)^scale2(g[T.s],T.p),z=scale2(g[T.p],T.t)^scale2(g[T.t],T.p);T.badmask(v,z,delta,bad[j]);}
 for(auto const&h:lifts){bool ok=true;for(int j=0;j<15;j++){if(triples[j].fails(h,bad[j])){ok=false;break;}++prefix[j];}if(ok){++leaves;if(leaves<5)cout<<"survivor "<<key(a)<<","<<key(b)<<" lifts="<<(int)h[2]<<","<<(int)h[4]<<","<<(int)h[8]<<"\n";}}
}
cout<<"independent scalar lift candidates="<<sols.size()*15*lifts.size()<<" prefix counts:";for(auto n:prefix)cout<<" "<<n;cout<<" leaves="<<leaves<<"\n";assert(leaves==0);
}

int main(){trace_test();glue_test();}

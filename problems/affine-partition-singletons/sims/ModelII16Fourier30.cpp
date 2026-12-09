#include <bits/stdc++.h>
using namespace std;using U=uint64_t;
template<int W>struct V{
 array<U,W> p{},n{};
 void neg(){swap(p,n);}
 void add(const V&b){for(int i=0;i<W;i++){U x=p[i],y=n[i],z=b.p[i],w=b.n[i];p[i]=(x&~(z|w))|(z&~(x|y))|(y&w);n[i]=(y&~(z|w))|(w&~(x|y))|(x&z);}}
 void sub(const V&b){for(int i=0;i<W;i++){U x=p[i],y=n[i],z=b.n[i],w=b.p[i];p[i]=(x&~(z|w))|(z&~(x|y))|(y&w);n[i]=(y&~(z|w))|(w&~(x|y))|(x&z);}}
 int pivot()const{for(int j=W-1;j>=0;j--){U z=p[j]|n[j];if(z)return 64*j+63-__builtin_clzll(z);}return -1;}
 int at(int k)const{return (p[k/64]>>(k%64)&1)?1:(n[k/64]>>(k%64)&1)?-1:0;}
 void set(int k,int a){assert(at(k)==0);if(a==1)p[k/64]|=1ull<<(k%64);else if(a==-1)n[k/64]|=1ull<<(k%64);else assert(!a);}
};
template<int W>struct Basis{
 array<V<W>,64*W> v{};array<bool,64*W> present{};vector<int>piv;
 void add(V<W>x){int j;while((j=x.pivot())>=0){if(!present[j]){if(x.at(j)<0)x.neg();v[j]=x;present[j]=true;piv.insert(lower_bound(piv.begin(),piv.end(),j,greater<int>()),j);return;}if(x.at(j)>0)x.sub(v[j]);else x.add(v[j]);}}
 V<W> reduce(V<W>x)const{for(int j:piv){int c=x.at(j);if(c>0)x.sub(v[j]);else if(c<0)x.add(v[j]);}return x;}
};
struct Key{uint8_t a,b,c,w,tr;};vector<Key>keys;vector<uint16_t>emask;vector<vector<uint8_t>>patterns;int M[16][16],sq[16],T[16];
int mul(int a,int b){int r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&16)a^=19;}return r;}
void setup(){for(int a=0;a<16;a++)for(int b=0;b<16;b++)M[a][b]=mul(a,b);for(int a=0;a<16;a++)sq[a]=M[a][a];for(int a=0;a<16;a++)T[a]=a^sq[a]^sq[sq[a]]^sq[sq[sq[a]]];}
V<8> column(Key k,int u){V<8> v;auto [a,b,c,w,tr]=k;for(int x=0;x<16;x++){int X=a==16?b:x,Y=a==16?x:M[a][x]^b;v.set(X*16+Y,1-2*T[M[u][M[c][x]]]);int A=a==16?x:c^M[a][x],D=a==16?c:x;v.set(256+A*16+D,1-2*T[M[u][M[b][x]]]);}return v;}
vector<V<8>> red[16];
vector<V<1>> dependencies(const vector<V<16>>&cols){array<V<16>,1024>piv{};array<V<1>,1024>rel{};array<bool,1024>have{};vector<V<1>>ker;for(int i=0;i<(int)cols.size();i++){auto x=cols[i];V<1> y;y.set(i,1);int j;while((j=x.pivot())>=0){int a=x.at(j);if(!have[j]){if(a<0){x.neg();y.neg();}piv[j]=x;rel[j]=y;have[j]=true;break;}if(a>0){x.sub(piv[j]);y.sub(rel[j]);}else{x.add(piv[j]);y.add(rel[j]);}}if(j<0)ker.push_back(y);}return ker;}
// All nonpivot coefficients must be nonzero, hence +/-1. Record signs of each solution.
vector<U> nowherezero(const vector<V<1>>&ker,int n,bool all=true){U full=(1ull<<n)-1,covered=0;for(auto&r:ker)covered|=r.p[0]|r.n[0];if(covered!=full)return {};vector<U>suffix(ker.size()+1,0);for(int i=(int)ker.size()-1;i>=0;i--)suffix[i]=suffix[i+1]|ker[i].p[0]|ker[i].n[0];vector<U>ans;
 function<void(int,V<1>)>dfs=[&](int i,V<1>x){if((~(x.p[0]|x.n[0])&full&~suffix[i]))return;if(i==(int)ker.size()){ans.push_back(x.n[0]);return;}auto y=x;y.add(ker[i]);dfs(i+1,y);if(!all&&!ans.empty())return;x.sub(ker[i]);dfs(i+1,x);};dfs(0,V<1>{});return ans;}
vector<U> signs(const vector<int>&si,const vector<int>&tr,int u,bool all,int&dim){Basis<8>B0,B1;for(int j:tr){B0.add(red[u][j]);B1.add(red[u^1][j]);}vector<V<16>>cols;for(int j:si){auto x=B0.reduce(red[u][j]),y=B1.reduce(red[u^1][j]);if(keys[j].tr)y.neg();V<16>z;for(int k=0;k<8;k++){z.p[k]=x.p[k];z.n[k]=x.n[k];z.p[k+8]=y.p[k];z.n[k+8]=y.n[k];}cols.push_back(z);}auto ker=dependencies(cols);dim=ker.size();return nowherezero(ker,si.size(),all);}

struct Inc{array<U,64>p{},q{};bool disjoint(const Inc&b)const{for(int j=0;j<64;j++)if((p[j]&b.p[j])||(q[j]&b.q[j]))return false;return true;}void join(const Inc&b){for(int j=0;j<64;j++){p[j]|=b.p[j];q[j]|=b.q[j];}}};
Inc incidence(Key k,int e){Inc v;auto [a,b,c,w,tr]=k;for(int x=0;x<16;x++){int X=a==16?b:x,Y=a==16?x:M[a][x]^b,z=M[c][x]^e;int i=(X*16+Y)*16+z;v.p[i/64]|=1ull<<(i%64);int A=a==16?x:c^M[a][x],D=a==16?c:x,C=M[b][x]^e;int j=(A*16+D)*16+C;v.q[j/64]|=1ull<<(j%64);}return v;}
vector<array<Inc,16>>inc;
int offset[2][2][2][2];
// Compute joint character-sign vectors and check their actual single-line offsets.
struct Count{uint64_t joint=0,normalized=0,disjoint=0,domains=0;};
Count crosscheck(int id,const vector<int>&si,const vector<int>&tr,vector<vector<U>>&D,ofstream&out){
 Count cnt;int ny=keys.size();unordered_set<U>S2(D[2].begin(),D[2].end()),S4(D[4].begin(),D[4].end()),S6(D[6].begin(),D[6].end());
 for(U x8:D[8]){
  vector<U>A,B;unordered_set<U>C;
  for(U x10:D[10])if(S2.count(x8^x10))A.push_back(x8^x10);
  for(U x12:D[12])if(S4.count(x8^x12))B.push_back(x8^x12);
  for(U x14:D[14])if(S6.count(x8^x14))C.insert(x8^x14);
  for(U x2:A)for(U x4:B)if(C.count(x2^x4)){
   cnt.joint++;vector<int>E;bool ok=true;
   for(int i=0;i<56;i++){int j=si[i];int e=offset[keys[j].tr][x2>>i&1][x4>>i&1][x8>>i&1];if(!(emask[j]>>e&1)){ok=false;break;}E.push_back(e);}if(!ok)continue;cnt.normalized++;
   Inc I;for(int i=0;i<56;i++){auto&v=inc[si[i]][E[i]];if(!I.disjoint(v)){ok=false;break;}I.join(v);}if(!ok)continue;cnt.disjoint++;
   vector<uint16_t>remain(ny);for(int j=0;j<ny;j++)if(keys[j].w==2||patterns[id][j]&&keys[j].w==3){for(int e=0;e<16;e++)if((emask[j]>>e&1)&&I.disjoint(inc[j][e]))remain[j]|=1u<<e;if(__builtin_popcount(remain[j])<keys[j].w){remain[j]=0;if(keys[j].w==3){ok=false;break;}}}if(!ok)continue;
   // Every weight-two projected bundle must have at least one possible direction.
   set<pair<int,int>>B2,D2;for(int j=0;j<ny;j++)if(remain[j]&&keys[j].w==2){B2.insert({keys[j].a,keys[j].b});D2.insert({keys[j].a,keys[j].c});}if(B2.size()!=54||D2.size()!=54)continue;
   cnt.domains++;out<<id;for(int i=0;i<56;i++)out<<" "<<si[i]<<":"<<E[i];out<<"\n";out.flush();
  }
 }
 return cnt;
}
int main(int argc,char**argv){setup();ifstream f(argv[1],ios::binary);int ny,n;f.read((char*)&ny,4);f.read((char*)&n,4);keys.resize(ny);emask.resize(ny);for(int j=0;j<ny;j++){f.read((char*)&keys[j],5);f.read((char*)&emask[j],2);}patterns.resize(n,vector<uint8_t>(ny));for(auto&x:patterns)f.read((char*)x.data(),ny);assert(f.good());int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):n;for(int u=2;u<16;u++){Basis<8>B;for(auto k:keys)if(k.w==2)B.add(column(k,u));for(auto k:keys)red[u].push_back(B.reduce(column(k,u)));}
 inc.resize(ny);for(int j=0;j<ny;j++)for(int e=0;e<16;e++)if(emask[j]>>e&1)inc[j][e]=incidence(keys[j],e);set<array<int,4>> chars;for(int e=0;e<16;e++){array<int,4> v{T[e],T[M[2][e]],T[M[4][e]],T[M[8][e]]};assert(chars.insert(v).second);offset[v[0]][v[1]][v[2]][v[3]]=e;}
 ofstream out(argc>4?argv[4]:"fouriersingles.txt");Count total;int order[]={8,10,12,14,2,4,6};int fail[16]={};int survived=0;for(int i=lo;i<hi;i++){vector<int>si,tr;for(int j=0;j<ny;j++)if(patterns[i][j]){if(keys[j].w==1)si.push_back(j);else if(keys[j].w==3)tr.push_back(j);else assert(false);}assert(si.size()==56&&tr.size()==24);bool ok=true;vector<vector<U>>D(16);vector<int>dims;for(int u:order){int d;D[u]=signs(si,tr,u,true,d);dims.push_back(d);if(D[u].empty()){fail[u]++;ok=false;break;}}
 if(ok){survived++;cout<<"SURV "<<i<<" dims";for(int d:dims)cout<<" "<<d;cout<<" sizes";for(int u:order)cout<<" "<<D[u].size();auto c=crosscheck(i,si,tr,D,out);total.joint+=c.joint;total.normalized+=c.normalized;total.disjoint+=c.disjoint;total.domains+=c.domains;cout<<" joint "<<c.joint<<" normalized "<<c.normalized<<" disjoint "<<c.disjoint<<" domains "<<c.domains<<endl;}
 if((i-lo+1)%100==0){cout<<"progress "<<i+1<<" survived "<<survived<<endl;}}
 cout<<"TOTAL "<<hi-lo<<" survived "<<survived<<" fails";for(int u:order)cout<<" "<<u<<":"<<fail[u];cout<<" joint "<<total.joint<<" normalized "<<total.normalized<<" disjoint "<<total.disjoint<<" domains "<<total.domains<<endl;
 if(lo==0&&hi==n){assert(n==1820&&survived==22&&fail[8]==1715&&fail[10]==76&&fail[12]==7&&total.joint==1135320&&total.normalized==141915&&total.disjoint==11710&&total.domains==2518);}
 return 0;
}

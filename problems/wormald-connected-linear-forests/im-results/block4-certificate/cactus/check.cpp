// Joint monotone saturation for subcubic bare cactus pieces.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using V=array<int,3>;
V Z={0,0,0},W={1,0,0},B={-1,0,-1},C={-1,-1,0},VV={2,1,1};
V Q[6]={{},{},{-1,-1,-1},{-2,-1,-1},{-3,-1,-2},{-4,-2,-2}};
V add(V a,V b){for(int i=0;i<3;i++)a[i]+=b[i];return a;}
V neg(V a){for(int&i:a)i=-i;return a;} V sg(int c,V a){return c?neg(a):a;}
V scale(int n,V a){for(int&i:a)i*=n;return a;}
int R=2,M=3,S,NP,NT;
struct P{int p;V z;}; struct T{int c,f,l;V d;};
int pid(int p,V z){if(p<1||p>4)return -1;for(int x:z)if(abs(x)>R)return -1;int s=2*R+1;return ((p-1)*s+z[0]+R)*s*s+(z[1]+R)*s+z[2]+R;}
P pdec(int i){int s=2*R+1;V z;for(int j=2;j>=0;j--){z[j]=i%s-R;i/=s;}return {i+1,z};}
int tid(int c,int f,int l,V d){if(f<0||f>4||l<0||l>4)return -1;for(int x:d)if(abs(x)>M)return -1;return ((c*5+f)*5+l)*S*S*S+(d[0]+M)*S*S+(d[1]+M)*S+d[2]+M;}
T tdec(int i){V d;for(int j=2;j>=0;j--){d[j]=i%S-M;i/=S;}int l=i%5;i/=5;int f=i%5;return {i/5,f,l,d};}
V H(int p){return p?Q[p+1]:Z;}
struct Bits{vector<U>b;Bits(int n=0):b((n+63)/64){};void set(int i){if(i>=0)b[i/64]|=U(1)<<(i%64);}bool has(int i)const{return (b[i/64]>>(i%64))&1;}bool subset(const Bits&z)const{for(size_t i=0;i<b.size();i++)if(b[i]&~z.b[i])return false;return true;}int size()const{int n=0;for(auto x:b)n+=__builtin_popcountll(x);return n;}template<class Fn>void each(Fn fn)const{for(size_t j=0;j<b.size();j++){U x=b[j];while(x){int i=64*j+__builtin_ctzll(x);x&=x-1;fn(i);}}}void merge(const Bits&z){for(size_t i=0;i<b.size();i++)b[i]|=z.b[i];}};
vector<Bits> ju,jb; Bits leaf; vector<array<int,3>> tr; vector<vector<int>> cl;vector<int> masks;
void init(){S=2*M+1;NP=4*pow(2*R+1,3);NT=50*S*S*S;leaf=Bits(NP);ju.assign(NP,Bits(NP));jb.assign(NP*NP,Bits(NP));cl.resize(NT);masks.resize(NP);tr.assign(NT*NP,{-1,-1,-1});
 auto join=[&](int i,int j,Bits&out){int k=(i>=0)+(j>=0),s=2-k;P p=i>=0?pdec(i):P{0,Z},q=j>=0?pdec(j):P{0,Z};for(int c=0;c<(i>=0?2:1);c++)for(int d=0;d<(j>=0?2:1);d++)for(int r=0;r<=s;r++){
 int deg[2]={1+r,s-r},w[2]={1+2*r,1+2*(s-r)};V e=scale(2*r-s,VV);
 if(i>=0){deg[c]++;w[c]+=p.p;e=add(e,sg(c,add(p.z,neg(Q[p.p+1]))));}
 if(j>=0){deg[d]++;w[d]+=q.p;e=add(e,sg(d,add(q.z,neg(Q[q.p+1]))));}
 if(deg[0]<1||deg[0]>2||deg[1]<1||deg[1]>2||w[0]>4||w[1]<2||w[1]>5)continue;
 out.set(pid(w[0],add(add(e,neg(Q[w[1]])),Q[w[0]+1])));}};
 join(-1,-1,leaf);for(int i=0;i<NP;i++){join(i,-1,ju[i]);for(int j=0;j<NP;j++)join(i,j,jb[i*NP+j]);P p=pdec(i);if(p.p<=3){V d=add(add(add(p.z,neg(Q[p.p+1])),VV),Q[p.p+2]);if(d==Z)masks[i]|=1;if(d==W)masks[i]|=2;if(d==neg(W))masks[i]|=4;if(d==B)masks[i]|=8;if(d==neg(B))masks[i]|=16;if(d==C)masks[i]|=32;if(d==neg(C))masks[i]|=64;}}
 for(int i=0;i<NT;i++){auto[c,f,l,d]=tdec(i);if((!f&&c)||(!l&&f))continue;V raw=add(add(d,neg(H(f))),neg(sg(c,H(l))));for(int j=0;j<NP;j++){auto[p,z]=pdec(j);auto &t=tr[i*NP+j];if(l<4)t[0]=tid(c,f,l+1,add(add(raw,sg(1-c,z)),add(H(f),sg(c,H(l+1)))));for(int s=0;s<2;s++){int a=l+1+(s==c?p:0),u=1+(s!=c?p:0);if(u>4||a>5||(!f&&a>4))continue;V x=add(raw,sg(s,add(z,neg(Q[p+1]))));int ff=f?f:a;if(f)x=add(x,sg(c,Q[a]));x=add(x,add(H(ff),sg(1-c,H(u))));t[1+s]=tid(1-c,ff,u,x);}}
 if(!f)continue;auto out=[&](int p,int b,V e){if(p<1||p>4||b<2||b>5)return;int k=pid(p,add(add(e,neg(Q[b])),Q[p+1]));if(k>=0)cl[i].push_back(k);};if(c==0)out(1,f+l+1,neg(raw));else{out(f+1,l+1,raw);out(l+1,f+1,neg(raw));}}
 cerr<<"INIT NP "<<NP<<" NT "<<NT<<endl;
}
Bits unary(const Bits&a){Bits o(NP);a.each([&](int i){o.merge(ju[i]);});return o;}
Bits binary(const Bits&a,const Bits&b){Bits o(NP);a.each([&](int i){b.each([&](int j){o.merge(jb[i*NP+j]);});});return o;}
Bits step(const Bits&a,const Bits&b){Bits o(NT);vector<int> ps;b.each([&](int j){ps.push_back(j);});a.each([&](int i){for(int j:ps)for(int k:tr[i*NP+j])o.set(k);});return o;}
Bits close(const Bits&a){Bits o(NP);a.each([&](int i){for(int k:cl[i])o.set(k);});return o;}
bool valid(int p,const Bits&a){int m=0;a.each([&](int i){m|=masks[i];});return p?((m&6)==6||(m&24)==24||(m&96)==96):(m&1);}
struct Node{Bits b;int key,n;bool alive=true;string witness;};vector<Node> pn,tn;vector<int> pa[2],ta[8];vector<pair<bool,int>>todo;int maxlen=3;bool unlimited=false;
string cat(string a,string b){if(a.size()+b.size()>1000)return a.substr(0,200)+"..."+b.substr(0,200);return a+b;}
bool insert(bool isP,int key,Bits b,string w){auto&ns=isP?pn:tn;auto&A=isP?pa[key]:ta[key];if(isP&&!valid(key,b)){cerr<<"FAIL P parity "<<key<<" size "<<b.size()<<" witness "<<w<<endl;int m=0;b.each([&](int i){m|=masks[i];});cerr<<"mask "<<m<<endl;exit(1);}int n=b.size();for(int i:A)if(ns[i].n<=n&&ns[i].b.subset(b))return false;size_t j=0;for(int i:A){if(n<=ns[i].n&&b.subset(ns[i].b))ns[i].alive=false;else A[j++]=i;}A.resize(j);A.push_back(ns.size());todo.emplace_back(isP,ns.size());ns.push_back({move(b),key,n,true,move(w)});return true;}
vector<int> liveP(){vector<int> a=pa[0];a.insert(a.end(),pa[1].begin(),pa[1].end());return a;}
vector<int> liveT(){vector<int>a;for(auto&v:ta)a.insert(a.end(),v.begin(),v.end());return a;}
int nextkey(int k,int p){return 2*min(unlimited?2:maxlen,k/2+1)+((k%2)^p);}
bool canstep(int k){return unlimited||k/2<maxlen;}
Bits virt;
int main(int argc,char**argv){if(argc>1){string s=argv[1];unlimited=s=="all";if(!unlimited)maxlen=stoi(s);}if(argc>2)R=stoi(argv[2]);if(argc>3)M=stoi(argv[3]);init();virt=Bits(NP);virt.set(pid(2,Z));Bits seed(NT);seed.set(tid(0,0,0,Z));insert(true,0,leaf,"v");insert(false,1,seed,"C(");size_t processed=0;for(size_t i=0;i<todo.size();i++){auto[isp,idx]=todo[i];if(isp){if(!pn[idx].alive)continue;auto n=pn[idx];insert(true,n.key^1,unary(n.b),"J("+n.witness+")");for(int j:liveP()){auto x=pn[j];insert(true,n.key^x.key,binary(n.b,x.b),cat("J("+n.witness+",",x.witness+")"));}for(int j:liveT()){auto x=tn[j];if(canstep(x.key))insert(false,nextkey(x.key,n.key),step(x.b,n.b),cat(x.witness,n.witness+","));}}
 else{if(!tn[idx].alive)continue;auto n=tn[idx];if(n.key/2>=2)insert(true,n.key%2,close(n.b),n.witness+")");if(canstep(n.key)){insert(false,nextkey(n.key,1),step(n.b,virt),n.witness+"E,");for(int j:liveP()){auto x=pn[j];insert(false,nextkey(n.key,x.key),step(n.b,x.b),cat(n.witness,x.witness+","));}}}processed++;if(processed%100==0){cerr<<"step "<<processed<<" queue "<<i<<"/"<<todo.size()<<" P "<<pa[0].size()<<","<<pa[1].size()<<" T ";for(auto&a:ta)cerr<<a.size()<<",";cerr<<endl;}}
 cerr<<"SATURATED P "<<pa[0].size()<<","<<pa[1].size()<<" T ";for(auto&a:ta)cerr<<a.size()<<",";cerr<<endl;
 // A final explicit closure check is needed; these checks suffice without trusting the discovery queue.
 auto contains=[&](bool isP,int key,const Bits&b){auto&ns=isP?pn:tn;auto&A=isP?pa[key]:ta[key];int n=b.size();for(int i:A)if(ns[i].n<=n&&ns[i].b.subset(b))return true;return false;};assert(contains(true,0,leaf)&&contains(false,1,seed));size_t checks=0;
 for(int i:liveP()){auto&a=pn[i];assert(valid(a.key,a.b));assert(contains(true,a.key^1,unary(a.b)));checks++;for(int j:liveP()){auto&b=pn[j];assert(contains(true,a.key^b.key,binary(a.b,b.b)));checks++;}}
 for(int i:liveT()){auto&a=tn[i];if(a.key/2>=2){assert(contains(true,a.key%2,close(a.b)));checks++;}if(canstep(a.key)){assert(contains(false,nextkey(a.key,1),step(a.b,virt)));checks++;for(int j:liveP()){auto&b=pn[j];assert(contains(false,nextkey(a.key,b.key),step(a.b,b.b)));checks++;}}}
 cerr<<"CLOSED checks "<<checks<<endl;
}

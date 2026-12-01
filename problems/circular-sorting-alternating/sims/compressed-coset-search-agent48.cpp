// C++17: p g odd_coset_index batch_limit seed [varied_cosets=2]
// See im-results/prime659-compressed-agent48.md for the mathematical reduction.
// Reproduce witness: ./search 659 2 7 200000 77748 2
#include <bits/stdc++.h>
using namespace std; using u64=uint64_t;
struct RNG{u64 x; unsigned next(){x^=x>>12;x^=x<<25;x^=x>>27;return (x*2685821657736338717ULL)>>32;} unsigned mod(unsigned m){return (u64(next())*m)>>32;}};
struct Cand{int a,b,da,db;};
int main(int argc,char**argv){assert(argc>=5);int p=atoi(argv[1]),g=atoi(argv[2]),d=atoi(argv[3]);u64 lim=strtoull(argv[4],0,10),seed=argc>5?strtoull(argv[5],0,10):1234567;int kvars=argc>6?atoi(argv[6]):2;assert(kvars==1||kvars==2);assert(p<=32767&&p%4==3&&d>=3&&d<31&&d%2&&(p-1)%d==0&&seed); RNG rng{seed};int m=(p-1)/d,nvar=kvars*m;
vector<int> lg(p,-1),pw(p-1),cl(p),idx(p,-1),vert(nvar);int x=1;for(int i=0;i<p-1;i++){assert(lg[x]<0);lg[x]=i;pw[i]=x;cl[x]=i%d;x=x*g%p;}assert(x==1);for(int i=0;i<kvars;i++)for(int j=0;j<m;j++){int t=pw[i+d*j];vert[i*m+j]=t;idx[t]=i*m+j;}
vector<vector<int>> buckets(d*d);for(int a=2;a<p;a++) buckets[cl[a]*d+cl[a-1]].push_back(a);
vector<uint16_t> mul(p*p);for(int a=0;a<p;a++)for(int x=0;x<p;x++)mul[a*p+x]=a*x%p;
vector<int> u(d),v(d),a(d);vector<int> ret(nvar),len(nvar);vector<uint32_t> seen(p),vseen(nvar);uint32_t stamp=0,vstamp=0;vector<u64>pass(d+1);u64 feas=0,par=0,zero=0,blocks=0;vector<Cand> cs;
auto cyclezero=[&](int aa,int bb){int mask=0;for(int i=0;i<d;i++)if(!(mask>>i&1)){int j=i,len=0,psum=0;do{mask|=1<<j;len++;psum^=lg[j==0?aa:j==1&&kvars==2?bb:a[j]]&1;j=u[j];}while(j!=i);if((len&1)&&!psum)return false;}return true;};
auto make_ret=[&](int shift){if(++stamp==0){fill(seen.begin(),seen.end(),0);stamp=1;}auto nxt=[&](int y){int val=mul[a[cl[y]]*p+y]+shift;return val>=p?val-p:val;};
 for(int i=0;i<nvar;i++){int y=vert[i],l=0;do{assert(seen[y]!=stamp);seen[y]=stamp;y=nxt(y);l++;}while(idx[y]<0);ret[i]=idx[y];len[i]=l;}
 for(int x=0;x<p;x++)if(seen[x]!=stamp){int y=x,l=0;do{seen[y]=stamp;y=nxt(y);l++;}while(y!=x);if(l>1&&(l&1))return false;}return true;};
auto check=[&](Cand c){if(++vstamp==0){fill(vseen.begin(),vseen.end(),0);vstamp=1;}for(int i=0;i<nvar;i++)if(vseen[i]!=vstamp){int j=i,l=0;do{vseen[j]=vstamp;int k=j<m?j+c.da:j+c.db; if(j<m){if(k>=m)k-=m;}else if(k>=2*m)k-=m; l+=len[k];j=ret[k];}while(j!=i);if(l>1&&(l&1))return false;}return true;};
for(u64 iter=1;iter<=lim;iter++){
 iota(u.begin(),u.end(),0);iota(v.begin(),v.end(),0);for(int i=d-1;i>0;i--){swap(u[i],u[rng.mod(i+1)]);swap(v[i],v[rng.mod(i+1)]);}int z=0;bool ok=1;
 for(int i=0;i<d;i++){auto &b=buckets[((u[i]-i+d)%d)*d+(v[i]-i+d)%d];if(b.empty()){ok=0;break;}a[i]=b[rng.mod(b.size())];if(i>=kvars)z^=lg[a[i]]&1;}if(!ok)continue;blocks++;
 auto &b0=buckets[((u[0]+d)%d)*d+((v[0]+d)%d)];auto &b1=buckets[((u[1]-1+d)%d)*d+(v[1]-1+d)%d];cs.clear();int log0=lg[a[0]],log1=lg[a[1]];
 for(int aa:b0){if(kvars==1){feas++;if((z^(lg[aa]&1)))continue;par++;if(!cyclezero(aa,a[1]))continue;cs.push_back({aa,a[1],(lg[aa]-log0+p-1)/d%m,0});}else for(int bb:b1){feas++;if(z^((lg[aa]^lg[bb])&1))continue;par++;if(!cyclezero(aa,bb))continue;cs.push_back({aa,bb,(lg[aa]-log0+p-1)/d%m,(lg[bb]-log1+p-1)/d%m});}}
 zero+=cs.size();
 for(int k=0;k<d&&!cs.empty();k++){if(!make_ret(pw[k])){cs.clear();break;}size_t j=0;for(Cand c:cs)if(check(c))cs[j++]=c;cs.resize(j);pass[k]+=j;}
 if(!cs.empty()){a[0]=cs[0].a;if(kvars==2)a[1]=cs[0].b;cout<<"FOUND "<<p<<" g="<<g<<" d="<<d<<" iter="<<iter<<" feasible="<<feas<<" a=";for(int aa:a)cout<<aa<<",";cout<<endl;return 0;}
}
cerr<<p<<" FINISHED "<<lim<<" blocks "<<blocks<<" feasible "<<feas<<" parity "<<par<<" zero "<<zero<<" pass ";for(int k=0;k<d;k++)cerr<<pass[k]<<",";cerr<<endl;return 1;
}

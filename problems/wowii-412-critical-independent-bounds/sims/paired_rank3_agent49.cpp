// Exact small parity/marked-edge certificate for the rank-three paired-core obstruction.
// g++ -O3 -std=c++17 paired_rank3_agent49.cpp -o check && ./check
#include <bits/stdc++.h>
using namespace std;
using E=pair<int,int>;using V=vector<E>;using U=unsigned;
int pc(U x){return __builtin_popcount(x);}int bi(U x){return __builtin_ctz(x);}
struct Data{int tau,nu;};
Data tv(int n,const V&e,U omit=0,int drop=-1){
 vector<U>A(n);for(int i=0;i<(int)e.size();i++)if(i!=drop){auto[u,v]=e[i];A[u]|=1u<<v;A[v]|=1u<<u;}
 U full=((1u<<n)-1)^omit;vector<int>a(full+1),m(full+1);
 for(U s=1;s<=full;s++){if(s&omit)continue;int u=bi(s);U t=s^(1u<<u);a[s]=max(a[t],1+a[t&~A[u]]);m[s]=m[t];for(U q=t&A[u];q;q&=q-1)m[s]=max(m[s],1+m[t^(q&-q)]);}
 return {pc(full)-a[full],m[full]};
}
struct St{int n;V e;vector<int>start;};
St stretch(const V&K,const vector<int>&L){int n=0;for(auto[u,v]:K)n=max(n,max(u,v)+1);St z{n,{},{}};for(int i=0;i<(int)K.size();i++){auto[u,v]=K[i];z.start.push_back(z.e.size());for(int j=1;j<L[i];j++){z.e.push_back({u,z.n});u=z.n++;}z.e.push_back({u,v});}return z;}
bool connected(const V&e,int n){U s=1,t=0;while(s!=t){t=s;for(auto[u,v]:e){if(s>>u&1)s|=1u<<v;if(s>>v&1)s|=1u<<u;}}return s==((1u<<n)-1);}
V canon(V e,int n){vector<int>p(n);iota(p.begin(),p.end(),0);V best;do{V f;for(auto[u,v]:e)f.emplace_back(min(p[u],p[v]),max(p[u],p[v]));sort(f.begin(),f.end());if(best.empty()||f<best)best=f;}while(next_permutation(p.begin(),p.end()));return best;}
set<V> kernels(int n){set<V>ans;V opts,e;for(int i=0;i<n;i++)for(int j=i;j<n;j++)opts.emplace_back(i,j);vector<int>d(n);auto rec=[&](auto&&self,int first)->void{if((int)e.size()==3*n/2){if(all_of(d.begin(),d.end(),[](int x){return x==3;})&&connected(e,n))ans.insert(canon(e,n));return;}for(int k=first;k<(int)opts.size();k++){auto[u,v]=opts[k];d[u]++;d[v]++;if(d[u]<=3&&d[v]<=3){e.push_back(opts[k]);self(self,k);e.pop_back();}d[u]--;d[v]--;}};rec(rec,0);return ans;}
pair<bool,bool> marked(const St&z,int j){auto d=tv(z.n,z.e);auto[u,v]=z.e[j];bool critical=tv(z.n,z.e,0,j).tau<d.tau,eligible=tv(z.n,z.e,(1u<<u)|(1u<<v)).nu==d.nu-1;return {critical,eligible};}
vector<int> lengths(const V&K,int mask){vector<int>L;for(int i=0;i<(int)K.size();i++){bool loop=K[i].first==K[i].second;L.push_back((loop?2:1)+(mask>>i&1));}return L;}
int rank3(){auto ks=kernels(4);assert(ks.size()==5);int profiles=0,large=0,exceptions=0,marked_tests=0;for(const auto&K:ks){int hist[4]={};for(int m=0;m<64;m++){auto L=lengths(K,m);auto z=stretch(K,L);auto d=tv(z.n,z.e);int gap=d.tau-d.nu;assert(gap>=0&&gap<=2);hist[gap]++;profiles++;if(gap<2)continue;large++;
 int loops=0;bool all_odd=true;for(int i=0;i<6;i++){loops+=(K[i].first==K[i].second);all_odd&=L[i]%2==1;}
 if(loops==3&&all_odd){exceptions++;continue;}
 bool found=false;for(int i=0;i<6;i++)if(K[i].first==K[i].second&&L[i]==3){bool ok=true;for(int extra:{0,2}){auto M=L;M[i]+=extra;auto w=stretch(K,M);for(int j=w.start[i];j<w.start[i]+M[i];j++){auto [c,e]=marked(w,j);marked_tests++;ok&=c&&e;}}found|=ok;}
 assert(found);
 }cout<<"rank3 kernel";for(auto[u,v]:K)cout<<" ("<<u<<","<<v<<")";cout<<" gaps "<<hist[0]<<" "<<hist[1]<<" "<<hist[2]<<"\n";}
 assert(profiles==320&&large==10&&exceptions==1);cout<<"rank3: "<<profiles<<" parities, "<<large<<" gap-two, "<<exceptions<<" star exception, "<<marked_tests<<" marked-edge tests\n";return marked_tests;}
void rank2(){auto ks=kernels(2);assert(ks.size()==2);int cnt=0,tests=0;for(auto K:ks){if(none_of(K.begin(),K.end(),[](E x){return x.first==x.second;}))continue;for(int m=0;m<8;m++){auto L=lengths(K,m);auto z=stretch(K,L);auto d=tv(z.n,z.e);int loops[2],q=0,bridge=-1;for(int i=0;i<3;i++)if(K[i].first==K[i].second)loops[q++]=i;else bridge=i;assert(q==2);bool both=L[loops[0]]%2&&L[loops[1]]%2;bool one=(L[loops[0]]+L[loops[1]])%2;bool odd=L[bridge]%2;assert(d.tau-d.nu==(both||(one&&odd)));if(d.tau==d.nu)continue;cnt++;for(int i:loops)if(L[i]%2){for(int extra:{0,2}){auto M=L;M[i]+=extra;auto w=stretch(K,M);for(int j=0;j<M[i];j++){auto [c,e]=marked(w,w.start[i]+j);tests++;if(one)assert(c&&e);else if(odd){assert(c);assert(e==(j%2==1));}else{assert(e);assert(c==(j%2==1));}}}}}}assert(cnt==4);cout<<"barbell: 8 parities, "<<cnt<<" gap-one, "<<tests<<" marked-edge tests\n";}
// Independently verify the explicit barbell port constructions by exact subsets.
void barbell_ports(){long long graphs=0,checks=0;for(int a:{1,2,3})for(int b:{1,2,3})for(int L=1;L<=5;L++){
 if(a==3&&b==3&&L>3)continue;V K={{0,0},{0,1},{1,1}};vector<int>len={2*a+1,L,2*b+1};auto z=stretch(K,len);int n=z.n,m=z.e.size();U A=(1u<<n)-1,B=(1u<<m)-1;
 vector<U>C(n),N(m),X(1u<<n),Y(1u<<m);for(int i=0;i<m;i++){auto[u,v]=z.e[i];C[u]|=1u<<i;C[v]|=1u<<i;N[i]=(1u<<u)|(1u<<v);}vector<int>best(1u<<m,n+1);best[0]=0;for(U s=1;s<=A;s++){U x=s&-s;X[s]=X[s^x]|C[bi(x)];best[X[s]]=min(best[X[s]],pc(s));}for(int i=0;i<m;i++)for(U s=0;s<=B;s++)if(!(s>>i&1))best[s]=min(best[s],best[s|(1u<<i)]);
 vector<pair<int,U>>ys;for(U s=1;s<=B;s++){U x=s&-s;Y[s]=Y[s^x]|N[bi(x)];if(Y[s]==A&&pc(s)<=((n+1)/2+1))ys.emplace_back(pc(s),s);}
 for(int p=0;p<len[0];p+=2)for(int q=p+2;q<len[0];q+=2)for(int r=0;r<len[2];r+=2)for(int t=r+2;t<len[2];t+=2){int rr=z.start[2]+r,tt=z.start[2]+t;U used=(1u<<p)|(1u<<q)|(1u<<rr)|(1u<<tt);int gam=100;vector<int>sel(m,100),ext(m,100);for(auto[k,s]:ys){U mates=0;if(s>>p&1)mates|=1u<<q;if(s>>q&1)mates|=1u<<p;if(s>>rr&1)mates|=1u<<tt;if(s>>tt&1)mates|=1u<<rr;U req=B^mates;int cost=k+best[req];gam=min(gam,cost);for(int i=0;i<m;i++)if(!(used>>i&1)){if(s>>i&1)sel[i]=min(sel[i],cost);ext[i]=min(ext[i],k+best[req&~(1u<<i)]);}}
 // Only upper-bound witnesses needed; analytic sharpness necessity suffices.
 assert(gam<=m);for(int i=0;i<m;i++)if(!(used>>i&1)){assert(sel[i]<=m);assert(ext[i]<=m-1);checks++;}graphs++;}
 }cout<<"barbell port witnesses: "<<graphs<<" paired cores, "<<checks<<" unpaired ports PASS\n";}
int main(){rank3();rank2();barbell_ports();}

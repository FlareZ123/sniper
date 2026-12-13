#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using U=uint64_t; using W=__uint128_t; using Z=boost::multiprecision::uint256_t;
constexpr U S=1ULL<<32;
U ceildiv(W a,W b){assert(b); W v=(a+b-1)/b;assert(v<=numeric_limits<U>::max());return U(v);}
U mul(U a,U b){return ceildiv(W(a)*b,S);}
U powup(U a,U b){U r=S;while(b){if(b&1)r=mul(r,a);b>>=1;if(b)a=mul(a,a);}return r;}
struct Stats{U n,N,S1;W S2;};
Stats stats(array<U,6>&a,int w,int rep){U n=1,phi=1,p1=1;W p2=1;for(int i=0;i<w;i++){U p=a[i];if(i==rep){n*=p*p;phi*=p*(p-1);p1*=3*p*p-2*p;p2*=W(p)*p*p*p+W(p)*p*p-p;}else{n*=p;phi*=p-1;p1*=2*p-1;p2*=W(p)*p+p-1;}}U c=rep<0?0:a[rep]-1;W S2=p2-W(n)*n-2*W(p1)+3*W(n)-1;if(c)S2-=W(c)*(2*(n/a[rep])-3);return {n,n-phi-1,p1-2*n+1-c,S2};}
bool early(const Stats&s,U J){if(J<=1)return true;U N=s.N,T=s.S1;W N2=W(N)*N;if(W(J-1)*(2*N+4*T)<=N2 && W(2)*T*(W(J)*J-1)<W(N)*(N+1))return true;if(W(J)*(2*N+4*T)>N2)return false;W q=(W(2)*J*T+N-1)/N;if(q+J>=N)return false;U L=N-J-(U)q;Z l=L,j=J;return j*j*Z(s.S2)*l+j*j*j*Z(T)*T<l*l*l*l;}
struct Branch{uint32_t flip,req;int parent,bit;};
struct Topology{
 int w,rep;array<int,6> E;vector<array<int,6>> H,O;vector<Branch> branches;
 bool compat(const array<int,6>&a,const array<int,6>&b)const{for(int j=0;j<w;j++)if(a[j]+b[j]<E[j])return true;return false;}
 bool le(const array<int,6>&a,const array<int,6>&b)const{for(int j=0;j<w;j++)if(a[j]>b[j])return false;return true;}
 Topology(bool sf,int r):w(sf?6:5),rep(sf?-1:r){E.fill(1);if(rep>=0)E[rep]=2;
 int piv=w-1;if(rep==piv)piv--;array<int,6>a{};function<void(int)> gen=[&](int i){if(i==w){if(a==array<int,6>{})return;H.push_back(a);auto b=a;for(int j=0;j<w;j++)b[j]=E[j]-a[j];O.push_back(b);return;}for(a[i]=0;a[i]<=(i==piv?0:E[i]);a[i]++)gen(i+1);a[i]=0;};gen(0);
 vector<array<int,6>> chosen;function<void(int,uint32_t)> rec=[&](int i,uint32_t f){if(i==(int)H.size()){uint32_t req=f;for(int j=0;j<(int)H.size();j++)if(f>>j&1)for(int k=0;k<(int)H.size();k++)if(j!=k&&(f>>k&1)&&le(H[k],H[j])){req&=~(1u<<j);break;}branches.push_back({f,req,-1,-1});return;}for(int b=0;b<2;b++){auto v=b?O[i]:H[i];if(!compat(v,v))continue;bool ok=true;for(auto u:chosen)if(!compat(v,u)){ok=false;break;}if(!ok)continue;chosen.push_back(v);rec(i+1,f|(uint32_t(b)<<i));chosen.pop_back();}};rec(0,0);
 sort(branches.begin(),branches.end(),[](auto a,auto b){return make_pair(__builtin_popcount(a.flip),a.flip)<make_pair(__builtin_popcount(b.flip),b.flip);});map<uint32_t,int> ids;vector<int> hist(11);for(int j=0;j<(int)branches.size();j++){auto&b=branches[j];hist[__builtin_popcount(b.req)]++;if(b.flip){b.bit=__builtin_ctz(b.req);b.parent=ids.at(b.flip^(1u<<b.bit));}ids[b.flip]=j;}assert(branches.size()==(sf?2646:372));vector<int> expected=sf?vector<int>{1,31,195,605,780,543,300,135,45,10,1}:vector<int>{1,22,88,142,84,27,7,1,0,0,0};assert(hist==expected);
 }
 U weight(const array<int,6>&a,const array<U,6>&p)const{U r=1;for(int j=0;j<w;j++){int e=E[j]-a[j];if(e)r*=p[j]-1;if(e==2)r*=p[j];}return r;}
};
// Uniform low-half bound for P(exactly 2 marks and all required blocks hit)/(k+1), k>=K.
U bound(U D,U z,U K,const U*b,int r){if(z<2||K>D-z+1||K>D/2-1)return 0;U best=min(ceildiv(S,2*(K+1)),ceildiv(W(z)*S,2*D));U hi=min(D-z+1,D/2-1);
 for(int j=0;j<=r;j++){if(z+U(j)>D)break;U lo=max(K,U(j+1));if(lo>hi)break;U k=min(hi,max(lo,U(W(j+1)*D/(z+j-1))));
 U fact=S;bool ok=true;for(int i=0;i<j;i++){W num=W(b[i])*(k-1-i);if(num>D-2-i){ok=false;break;}fact=mul(fact,ceildiv(num*S,D-2-i));}if(!ok)continue;
 U base=0;U exp=k-1-j;if(exp){if(D<=U(j)+2)continue;base=ceildiv(W(D-z-j)*S,D-2-j);fact=mul(fact,powup(base,exp));}
 U pref=ceildiv(W(k)*z*(z-1)*S,W(2)*D*(D-1));best=min(best,mul(pref,fact));
 }
 return best;
}
struct Outcome{int stage;U val;};
Outcome tail(const Topology&t,const array<U,6>&p,U K,int maxstage=3){vector<U>a,b,d(t.branches.size());U D=0,base=0;for(int j=0;j<(int)t.H.size();j++){a.push_back(t.weight(t.H[j],p));b.push_back(t.weight(t.O[j],p));base+=a.back();D+=max(a.back(),b.back());}d[0]=base;for(int j=1;j<(int)d.size();j++){auto v=t.branches[j];d[j]=d[v.parent]-a[v.bit]+b[v.bit];assert(d[j]<=D);}assert(*max_element(d.begin(),d.end())==D);U rmax=t.rep<0?10:7;U clique=t.rep<0?0:ceildiv(W(p[t.rep]-1)*S,D);U generic=ceildiv(W(rmax)*(rmax-1)*S,2*(K+1-rmax));U target=10*S/21;
 U s=generic+clique;for(U v:d){if(D-v>=2)s+=min(ceildiv(S,2*(K+1)),ceildiv(W(D-v)*S,2*D));if(s>target)break;}if(s<=target)return{0,s};
 s=generic+clique;for(U v:d){s+=bound(D,D-v,K,nullptr,0);if(s>target)break;}if(s<=target)return{1,s};if(maxstage<2)return{-1,s};
 s=generic+clique;vector<array<U,10>> reqs(d.size());vector<int> rs(d.size());for(int j=0;j<(int)d.size();j++){uint32_t m=t.branches[j].req;while(m){int i=__builtin_ctz(m);m&=m-1;reqs[j][rs[j]++]=b[i];}sort(reqs[j].begin(),reqs[j].begin()+rs[j]);s+=bound(D,D-d[j],K,reqs[j].data(),rs[j]);}if(s<=target)return{2,s};if(maxstage<3)return{-1,s};
 s=clique;for(int j=0;j<(int)d.size();j++){U z=D-d[j];auto &r=reqs[j];int n=rs[j];s+=bound(D,z,K,r.data(),n);for(int u=0;u<n;u++)for(int v=0;v<u;v++){U w=z+r[u]+r[v];array<U,10> rem;int m=0;for(int i=0;i<n;i++)if(i!=u&&i!=v)rem[m++]=r[i];U coeff=ceildiv(W(2)*r[u]*r[v]*S,W(w)*(w-1));s+=mul(coeff,bound(D,w,K,rem.data(),m));}if(s>target)break;}if(s<=target)return{3,s};return{-1,s};
}
int main(int argc,char**argv){int only=argc>1?atoi(argv[1]):-1;for(int type=0;type<2;type++){if(only>=0&&only!=type)continue;U K=type?2872:435,C=8*K*K;int w=type?6:5;vector<int>P;int lim=type?(2*C/(3*5*7*11)+1):(C/(3*5*7)+1);vector<bool>sieve(lim+1,true);sieve[0]=sieve[1]=false;for(int i=2;i<=lim;i++)if(sieve[i]){P.push_back(i);if((U)i*i<=lim)for(U j=(U)i*i;j<=lim;j+=i)sieve[j]=false;}
for(int rep=0;rep<(type?1:w);rep++){Topology t(type,rep);U ct=0,fail=0;array<U,6>a{};array<U,5> hist{},maxval{};U minJ=K;function<void(int,int,U,U)> dfs=[&](int i,int st,U prod,U boundn){if(i==w){ct++;auto s=stats(a,w,type?-1:rep);if(!early(s,K-1)){U lo=1,hi=K-1;while(lo+1<hi){U mid=(lo+hi)/2;if(early(s,mid))lo=mid;else hi=mid;}minJ=min(minJ,lo);auto o=tail(t,a,lo+1);if(o.stage<0){fail++;if(fail<=30){cerr<<"FAIL "<<type<<' '<<rep<<" J="<<lo<<" n="<<s.n<<" val="<<o.val<<" p=";for(int h=0;h<w;h++)cerr<<a[h]<<',';cerr<<endl;}}else{hist[o.stage]++;maxval[o.stage]=max(maxval[o.stage],o.val);}}else hist[4]++;return;}for(int j=st;j<(int)P.size();j++){U p=P[j];W next=W(prod)*p;if(!type&&i==rep)next*=p;U b=i==0?C*p*p:boundn;int rem=w-i-1+(!type&&rep>i);W minprod=next;for(int k=0;k<rem&&minprod<b;k++)minprod*=p;if(minprod>=b){if(i==0){if((W)p*p*p*p>=C)break;continue;}break;}if(next<b){a[i]=p;dfs(i+1,j+1,U(next),b);}}};dfs(0,0,1,0);cout<<type<<' '<<rep<<" count="<<ct<<" fail="<<fail<<" minJ="<<minJ<<" hist";for(auto h:hist)cout<<' '<<h;cout<<" maxval";for(auto h:maxval)cout<<' '<<h;cout<<endl;}}
}

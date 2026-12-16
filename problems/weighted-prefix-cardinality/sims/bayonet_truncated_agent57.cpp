#include <bits/stdc++.h>
using namespace std; using I=int64_t;
struct B{array<uint64_t,6>a{}; explicit operator bool()const{return a[0]|a[1]|a[2]|a[3]|a[4]|a[5];}int bit()const{for(int j=0;j<6;j++)if(a[j])return 64*j+__builtin_ctzll(a[j]);return -1;}void set(int i){a[i/64]|=1ull<<(i%64);}void clear(int i){a[i/64]&=~(1ull<<(i%64));}B operator&(const B&b)const{B c;for(int j=0;j<6;j++)c.a[j]=a[j]&b.a[j];return c;}void sub(const B&b){for(int j=0;j<6;j++)a[j]&=~b.a[j];}};
struct S{int K,m,N; vector<pair<int,int>> V;vector<I>w;vector<B>adj;I target;uint64_t nodes=0,patterns=0;vector<int>chosen,found;
 void setup(int k,int initial){K=k;m=initial;I z=1;for(int i=m+1;i<K;i++)z*=3;target=0;for(int s=m;s<K;s++){target+=z;if(m==0||s>m)for(int i=0;i<=s;i++){V.emplace_back(i,s-i);w.push_back(z);}z=z/3*2;} N=V.size();assert(N<=384);adj.resize(N);}
 bool compat(pair<int,int>a,pair<int,int>b,uint32_t mask){int x=abs(a.first-b.first),y=abs(a.second-b.second);bool X=!x||(mask>>(x-1)&1),Y=y&&(mask>>(y-1)&1);return !X||Y;}
 bool rec(B P,I sum){nodes++;if(sum>target){found=chosen;return true;}if(!P)return false;int order[384],n=0;I bound[384],ub=0;B Q=P;while(Q){B R=Q;I mx=w[R.bit()];ub+=mx;while(R){int i=R.bit();order[n]=i;bound[n++]=ub;Q.clear(i);R.clear(i);R.sub(adj[i]);}}for(int t=n-1;t>=0;t--){if(sum+bound[t]<=target)return false;int i=order[t];chosen.push_back(i);if(rec(P&adj[i],sum+w[i]))return true;chosen.pop_back();P.clear(i);}return false;}
 bool run(){uint32_t lim=1u<<(K-1),step=1u<<max(1,m-1);for(uint32_t mask=0;mask<lim;mask+=step){patterns++;B all;vector<int>inds;for(int i=0;i<N;i++){bool ok=true;for(int j=0;j<m;j++)if(!compat(V[i],{j,0},mask)){ok=false;break;}if(ok){all.set(i);inds.push_back(i);}}fill(adj.begin(),adj.end(),B{});for(int i:inds)for(int j:inds){if(j>=i)break;if(compat(V[i],V[j],mask)){adj[i].set(j);adj[j].set(i);}}if(rec(all,0)){I mass=0;cout<<"FOUND K="<<K<<" m="<<m<<" mask="<<mask<<" target="<<target<<" words ";for(int i:found){mass+=w[i];cout<<V[i].first<<","<<V[i].second<<" ";}cout<<" weight="<<mass<<endl;return true;}}cerr<<"DONE K="<<K<<" m="<<m<<" patterns="<<patterns<<" nodes="<<nodes<<" target="<<target<<endl;return false;}
};
int dif(int A){int d=0;for(int a=0;a<31;a++)if(A>>a&1)for(int b=0;b<a;b++)if(A>>b&1)d|=1u<<(a-b-1);return d;}
struct T{S s;int m,K;uint64_t tilings=0;I maxAllowed=0;bool failed=false;
 T(int k,int a):m(a),K(k){s.setup(k,a);}
 void test(int A,int B){int da=dif(A),db=dif(B);if(da&db)return;tilings++;vector<pair<int,int>> low;for(int a=0;a<m;a++)if(A>>a&1)for(int b=0;a+b<m;b++)if(B>>b&1)low.emplace_back(a,b);assert(int(low.size())==m);
  uint32_t lim=(1u<<(K-1))-1,free=lim&~(da|db);for(uint32_t q=free;;q=(q-1)&free){uint32_t mask=q|db;s.patterns++;::B all;vector<int>inds;uint32_t bad[32]={}; // for each i, bitset of low trailing coordinates whose low leading partner has active input distance.
   for(int i=0;i<K;i++)for(auto [a,b]:low){int d=abs(i-a);if(!d||(mask>>(d-1)&1))bad[i]|=1u<<b;}
   for(int idx=0;idx<s.N;idx++){auto [i,j]=s.V[idx];bool ok=true;uint32_t z=bad[i];while(z){int b=__builtin_ctz(z);z&=z-1;int d=abs(j-b);if(!d||!(mask>>(d-1)&1)){ok=false;break;}}if(ok){all.set(idx);inds.push_back(idx);}}
   maxAllowed=max(maxAllowed,I(inds.size()));fill(s.adj.begin(),s.adj.end(),::B{});for(int i:inds)for(int j:inds){if(j>=i)break;if(s.compat(s.V[i],s.V[j],mask)){s.adj[i].set(j);s.adj[j].set(i);}}
   if(s.rec(all,0)){I mass=0;cout<<"FOUND K="<<K<<" m="<<m<<" A="<<A<<" B="<<B<<" mask="<<mask<<" target="<<s.target<<" words ";for(int i:s.found){mass+=s.w[i];cout<<s.V[i].first<<","<<s.V[i].second<<" ";}cout<<" weight="<<mass<<endl;failed=true;return;}if(!q)break;
  }
 }
 void rec(int A,int B,int d){if(failed)return;if(d==m){test(A,B);return;}int c=0;for(int a=0;a<=d;a++)c+=(A>>a&1)&&(B>>(d-a)&1);if(c==1)rec(A,B,d+1);else if(!c){rec(A|(1<<d),B,d+1);rec(A,B|(1<<d),d+1);}}
 bool run(){assert(m>=2);rec(3,1,2);cerr<<"DONE K="<<K<<" m="<<m<<" tilings="<<tilings<<" patterns="<<s.patterns<<" nodes="<<s.nodes<<" maxAllowed="<<maxAllowed<<" target="<<s.target<<" failed="<<failed<<endl;return failed;}
};
int main(int argc,char**argv){assert(argc>=4);string mode=argv[1];if(mode=="all"){int a=atoi(argv[2]),b=atoi(argv[3]);for(int K=a;K<=b;K++){S s;s.setup(K,0);if(s.run())return 1;}}else{assert(mode=="first"&&argc>=5);int m=atoi(argv[2]),a=atoi(argv[3]),b=atoi(argv[4]);for(int K=a;K<=b;K++){T t(K,m);if(t.run())return 1;}}}

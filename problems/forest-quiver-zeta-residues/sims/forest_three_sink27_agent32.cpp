// Exact m=27, q=2, n=2 weighted Y-core certificate.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <omp.h>
using namespace std;
using U=uint32_t;using V=uint64_t;
constexpr int M=27;
constexpr U bit(int i){return U(1)<<i;}
constexpr U range(int lo,int hi){return lo>hi?0:((bit(hi+1)-1)^(bit(lo)-1));}
int first(U x){assert(x);return __builtin_ctz(x);}
int last(U x){assert(x);return 31-__builtin_clz(x);}
int sumpos(U x){int s=0;while(x){s+=first(x);x&=x-1;}return s;}
struct Arm{U in,out;};
struct Msg{array<U,M> c{}; U support=1;};

template<U P,U X>struct Ring{
 array<U,2*M+1> power,inv,neggeom;
 U add(U a,U b)const{U c=a+b;return c>=P?c-P:c;}
 U neg(U a)const{return a?P-a:0;}
 U mul(U a,U b)const{return V(a)*b%P;}
 U pow(U a,U b)const{U z=1;while(b){if(b&1)z=mul(z,a);a=mul(a,a);b>>=1;}return z;}
 array<array<U,M>,M> outmul{},inmul{},R2{};
 Ring(){
  for(U d=2;V(d)*d<=P;d++)assert(P%d);
  power[0]=1;for(int e=1;e<=2*M;e++)power[e]=mul(power[e-1],X);assert(power[M]==2);
  for(int e=1;e<=2*M;e++){U d=add(1,neg(power[e]));assert(d);inv[e]=pow(d,P-2);assert(mul(d,inv[e])==1);neggeom[e]=neg(mul(power[e],inv[e]));}
  for(int S=1;S<M;S++)for(int s=1;s<S;s++){
    outmul[S][s]=mul(add(1,neg(power[M+S])),inv[S-s]);
    inmul[S][s]=mul(neg(mul(add(1,neg(power[S])),pow(power[S],P-2))),inv[M+s-S]);
  }
  for(int s=0;s<M;s++)for(int t=0;t<M;t++)R2[s][t]=R(s,t,0);
 }
 U R(int s,int t,int u)const{int k=(s>0)+(t>0)+(u>0),S=s+t+u;if(!k)return inv[2*M];if(k==1)return inv[M-S];if(k==2){assert(S<=2*M);return neggeom[S];}assert(M+S<=2*M);return neggeom[M+S];}
 Msg msg(Arm a)const{Msg b;b.c[0]=1;U p=a.out;while(p){int S=first(p);p&=p-1;U sum=1,v=b.support&~1U;while(v){int s=first(v);v&=v-1;b.c[s]=mul(b.c[s],outmul[S][s]);sum=add(sum,b.c[s]);}b.c[S]=neg(sum);b.support|=bit(S);}p=a.in;while(p){int S=first(p);p&=p-1;U v=b.support&~1U;while(v){int s=first(v);v&=v-1;b.c[s]=mul(b.c[s],inmul[S][s]);}}return b;}
 U eval(Msg const&a,Msg const&b,Msg const&c)const{U z=0;for(U v=a.support;v;v&=v-1){int s=first(v);for(U w=b.support;w;w&=w-1){int t=first(w);for(U y=c.support;y;y&=y-1){int u=first(y);z=add(z,mul(mul(a.c[s],b.c[t]),mul(c.c[u],R(s,t,u))));}}}return z;}
 // Fix the right arm, precontract it into a matrix indexed by left/common cuts.
 array<array<U,M>,M> mat(Msg const&b,int wl,int wc)const{array<array<U,M>,M> G{};for(int s=0;s<=wl;s++)for(int u=0;u<=wc;u++){V z=0;for(U v=b.support;v;v&=v-1){int t=first(v);z+=V(b.c[t])*R(s,t,u);}G[s][u]=z%P;}return G;}
 array<U,M> row(Msg const&a,array<array<U,M>,M> const&G,int wc)const{array<U,M> v{};for(int u=0;u<=wc;u++){V z=0;for(U y=a.support;y;y&=y-1){int s=first(y);z+=V(a.c[s])*G[s][u];}v[u]=z%P;}return v;}
 U dot(array<U,M> const&v,Msg const&c)const{V z=0;for(U y=c.support;y;y&=y-1){int u=first(y);z+=V(v[u])*c.c[u];}return z%P;}
};
const Ring<1999979,173476> R1;
const Ring<2000003,193377> R2;
struct Stats{V gen=0,unit=0,test=0,z1=0,z2=0,checksum=0;void merge(Stats const&s){gen+=s.gen;unit+=s.unit;test+=s.test;z1+=s.z1;z2+=s.z2;checksum=(checksum+s.checksum)%1999979;}};
struct AM{Arm a;Msg b;int B;};
// All mixed arms of mass W with terminal mass a; optionally fix inward set.
vector<AM> arms(int W,int a,U J=0){vector<AM> ans;if(J){assert(last(J)==W&&first(J)>a);U free=range(a+1,first(J)-1);for(U x=free;;x=(x-1)&free){Arm u{J,bit(a)|x};ans.push_back({u,R1.msg(u),sumpos(J)});if(!x)break;}}
 else {for(int k=a+1;k<=W;k++){U low=range(a+1,k-1),high=range(k+1,W-1);for(U x=low;;x=(x-1)&low){for(U y=high;;y=(y-1)&high){U j=bit(k)|bit(W)|y;Arm u{j,bit(a)|x};ans.push_back({u,R1.msg(u),sumpos(j)});if(!y)break;}if(!x)break;}} // k=W handled correctly, k<W mandatory W and k
 // count = 2^h + h*2^(h-1), h=W-a-1.
 int h=W-a-1;assert(ans.size()==(V(1)<<h)+(h?V(h)<<(h-1):0));}
 return ans;}
vector<AM> common(int W){vector<AM> ans;U free=range(1,W-1);for(U x=free;;x=(x-1)&free){Arm u{0,bit(W)|x};ans.push_back({u,R1.msg(u),0});if(!x)break;}assert(ans.size()==(V(1)<<(W-1)));return ans;}
// To avoid enormous memory when one arm is long, stream the large left arm.
template<class F>void stream_arms(int W,int a,U J,F &f){if(J){U free=range(a+1,first(J)-1);for(U x=free;;x=(x-1)&free){Arm u{J,bit(a)|x};f(u,sumpos(J));if(!x)break;}}
 else for(int k=a+1;k<=W;k++){U low=range(a+1,k-1),high=range(k+1,W-1);for(U x=low;;x=(x-1)&low){for(U y=high;;y=(y-1)&high){U j=bit(k)|bit(W)|y;f(Arm{j,bit(a)|x},sumpos(j));if(!y)break;}if(!x)break;}}}
// Each call is a full Cartesian group: fixed right inward J, left inward L (or unrestricted), masses wl,wr,wc.
void group(int a,int b,int wl,int wc,U J,U L,Stats &st){int wr=last(J);assert(wl+wr+wc<M);int br=sumpos(J),D=a+b;auto right=arms(wr,b,J);int h=wl-a-1;V nl=L?(V(1)<<(first(L)-a-1)):((V(1)<<h)+(h?V(h)<<(h-1):0));V nc=V(1)<<(wc-1);V expect=right.size()*nl*nc;V before=st.gen;
 // Check both fields only on P1 zeros. Exact modular bilinear form with fixed right arm.
 auto check=[&](Arm u,Arm v,Arm w,U z){st.test++;st.checksum=(st.checksum+z)%1999979;if(z)return;st.z1++;U z2=R2.eval(R2.msg(u),R2.msg(v),R2.msg(w));if(z2)return;st.z2++;
 #pragma omp critical
 cerr<<"DOUBLE ZERO "<<u.in<<","<<u.out<<" "<<v.in<<","<<v.out<<" "<<w.in<<","<<w.out<<endl;
 };
 // Retain smaller of left/common, stream other, so memory is bounded by the smaller message list.
 if(nc<=nl){auto cc=common(wc);for(auto const&r:right){auto G=R1.mat(r.b,wl,wc);auto f=[&](Arm u,int bl){int d=min({D,bl,br}),count=(D==d)+(bl==d)+(br==d);st.gen+=nc;if(count&1){st.unit+=nc;return;}auto v=R1.row(R1.msg(u),G,wc);for(auto const&c:cc)check(u,r.a,c.a,R1.dot(v,c.b));};stream_arms(wl,a,L,f);}}
 else{auto aa=arms(wl,a,L);vector<AM> left;for(auto const&u:aa){int d=min({D,u.B,br}),count=(D==d)+(u.B==d)+(br==d);st.gen+=nc;if(count&1)st.unit+=nc;else left.push_back(u);}for(auto const&r:right){if(&r!=&right[0]){st.gen+=nl*nc;st.unit+=(nl-left.size())*nc;}if(left.empty())continue;auto G=R1.mat(r.b,wc,wl);U free=range(1,wc-1);for(U x=free;;x=(x-1)&free){Arm c{0,bit(wc)|x};auto v=R1.row(R1.msg(c),G,wl);for(auto const&u:left)check(u.a,r.a,c,R1.dot(v,u.b));if(!x)break;}}}
 assert(st.gen-before==expect);
}
template<class F>void subsets(int lo,int hi,int s,U ne,F &f){if(!s){f(ne);return;}for(int r=lo;r<=min(hi,s);r++)subsets(r+1,hi,s-r,ne|bit(r),f);}
struct Job{int a,b,wl,wc;U J,L;bool B;};
int merge_main(int argc,char**argv){int mode=argc>1?atoi(argv[1]):0;vector<Job> jobs;for(int a=1;a<M-3;a++)for(int b=1;a+b<M-3;b++){int D=a+b;
 if(mode!=2){auto f=[&](U J){assert(J);int wr=last(J);for(int wl=a+1;wl<M-wr-1;wl++)for(int wc=1;wc<M-wr-wl;wc++)jobs.push_back({a,b,wl,wc,J,0,false});};subsets(b+1,D,D,0,f);}
 if(mode!=1&&a>=b)for(int wl=a+1;wl<D;wl++){auto f=[&](U J){assert(J);int wr=last(J);for(int wc=1;wc<M-wr-wl;wc++)jobs.push_back({a,b,wl,wc,J,bit(wl),true});};subsets(b+1,wl,wl,0,f);}}
 cerr<<"jobs="<<jobs.size()<<endl;vector<Stats> out(jobs.size());auto start=chrono::steady_clock::now();
 #pragma omp parallel for schedule(dynamic,1)
 for(int i=0;i<(int)jobs.size();i++){auto j=jobs[i];group(j.a,j.b,j.wl,j.wc,j.J,j.L,out[i]);if(out[i].gen>=10000000){
 #pragma omp critical
 cerr<<"job="<<i<<" a="<<j.a<<" b="<<j.b<<" wl="<<j.wl<<" wc="<<j.wc<<" J="<<j.J<<" gen="<<out[i].gen<<" test="<<out[i].test<<" z1="<<out[i].z1<<" z2="<<out[i].z2<<endl;}}
 Stats A,B;for(int i=0;i<(int)jobs.size();i++)(jobs[i].B?B:A).merge(out[i]);auto report=[](char const*n,Stats s){cout<<n<<" gen="<<s.gen<<" unit="<<s.unit<<" tested="<<s.test<<" z1="<<s.z1<<" z2="<<s.z2<<" checksum="<<s.checksum<<endl;assert(s.gen==s.unit+s.test);};report("A",A);report("B",B);cout<<"seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;assert(!A.z2&&!B.z2);
 return 0;
}

V out_count(int W,int a){assert(W>=a);return V(1)<<max(0,W-a-1);}
template<class F>void stream_out(int W,int a,F &f){U free=range(a+1,W-1);for(U x=free;;x=(x-1)&free){f(Arm{0,bit(a)|bit(W)|x});if(!x)break;}}
vector<AM> outs(int W,int a){vector<AM> v;auto f=[&](Arm u){v.push_back({u,R1.msg(u),0});};stream_out(W,a,f);assert(v.size()==out_count(W,a));return v;}
void spider_group(array<int,3> W,array<int,3> A,Stats &st){
 // Reorder only for efficiency: store the two smaller lists; stream larger one.
 array<int,3> ii={0,1,2};sort(ii.begin(),ii.end(),[&](int i,int j){return out_count(W[i],A[i])<out_count(W[j],A[j]);});
 int i=ii[0],j=ii[1],k=ii[2];auto fixed=outs(W[i],A[i]),small=outs(W[j],A[j]);
 for(auto const&b:fixed){auto G=R1.mat(b.b,W[k],W[j]);auto f=[&](Arm u){auto v=R1.row(R1.msg(u),G,W[j]);for(auto const&c:small){U z=R1.dot(v,c.b);st.gen++;st.test++;st.checksum=(st.checksum+z)%1999979;if(z)continue;st.z1++;if(R2.eval(R2.msg(u),R2.msg(b.a),R2.msg(c.a)))continue;st.z2++;
 #pragma omp critical
 cerr<<"SPIDER DOUBLE ZERO "<<u.out<<","<<b.a.out<<","<<c.a.out<<endl;
 }};stream_out(W[k],A[k],f);}
 assert(st.gen==out_count(W[0],A[0])*out_count(W[1],A[1])*out_count(W[2],A[2]));
}
int spider_main(){vector<array<int,5>> jobs;for(int a=1;a<M;a++)for(int b=a+1;b<M;b++)for(int A=a;A+2*b<M;A++)for(int B=b;A+B+b<M;B++)for(int C=b;A+B+C<M;C++)jobs.push_back({a,b,A,B,C});vector<Stats> out(jobs.size());auto start=chrono::steady_clock::now();cerr<<"spider jobs="<<jobs.size()<<endl;
 #pragma omp parallel for schedule(dynamic,1)
 for(int i=0;i<(int)jobs.size();i++){auto j=jobs[i];spider_group({j[2],j[3],j[4]},{j[0],j[1],j[1]},out[i]);}
 Stats S;for(auto u:out)S.merge(u);cout<<"spider gen="<<S.gen<<" tested="<<S.test<<" z1="<<S.z1<<" z2="<<S.z2<<" checksum="<<S.checksum<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;assert(!S.z2);
 return 0;
}
int main(int argc,char**argv){if(argc>1&&atoi(argv[1])==3)return spider_main();return merge_main(argc,argv);}

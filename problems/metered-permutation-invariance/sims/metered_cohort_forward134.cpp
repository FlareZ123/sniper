// Three disjoint first-failure families, exact prefix mass and cohort lower bound.
#define main oldmain
#include "metered_cohort_bridge134.cpp"
#undef main
vector<V> tailprefix(U K){vector<V> a(1u<<n);a[K]=1;U rem=ALL^K;for(U u=0;;u=(u-rem)&rem){U m=u|K;V v=a[m];if(v&&pc(m)<s){U zz=ALL^m;for(U z=zz;z;z&=z-1){int p=lsb(z),q=(z&(z-1))?lsb(z&(z-1)):n;a[m|(1u<<p)]+=v*(q-p);}}if(u==rem)break;}return a;}
I failgroup(U A,U D,const int*x,int j,int k,const Space&a,const vector<V>&F){
 assert(pc(A)==t&&pc(D)==s);assert(A>>x[j+1]&1);assert(D>>x[j]&1);
 U va=ALL^A,vd=ALL^D;
 if(j==k-1){int rA=run(A),rD=run(D);I zsum=0;for(int p=rA;p<rD;p++){int z=msb(va&((1u<<(p+1))-1));zsum+=F[a.id[(A^(1u<<x[j+1]))|(1u<<z)]];}return zsum;}
 I zsum=0;int p=max(run(A),run(D));while(p<n){int z=msb(va&((1u<<(p+1))-1)),w=msb(vd&((1u<<(p+1))-1));U v=(va|vd)&~((1u<<(p+1))-1);int q=v?lsb(v):n;zsum+=I(q-p)*failgroup((A^(1u<<x[j+1]))|(1u<<z),(D^(1u<<x[j]))|(1u<<w),x,j+1,k,a,F);p=q;}return zsum;
}
I forwardk(int k,const Space&a,const vector<V>&F){vector<U> ks;for(U K=1;K<=ALL;K++)if(pc(K)==k+1)ks.push_back(K);vector<I> result(ks.size());
#pragma omp parallel for schedule(dynamic,1)
 for(int i=0;i<(int)ks.size();i++){U K=ks[i],rem=ALL^K;auto w=tailprefix(K);vector<int>x;for(U m=K;m;m&=m-1)x.push_back(lsb(m));I tot=0;do{V factor=1;U mask=0;for(int z:x){factor*=gap(mask,z);mask|=1u<<z;}for(U u=0;;u=(u-rem)&rem){U m=u|K;if(pc(m)==s&&w[m])tot+=I(w[m])*factor*failgroup(m^(1u<<x[0]),m,x.data(),0,k,a,F);if(u==rem)break;}}while(next_permutation(x.begin(),x.end()));result[i]=tot;}
 I tot=0;for(I z:result)tot+=z;return tot;}
int main(int argc,char**argv){if(argc>1)n=atoi(argv[1]);if(argc>2)t=atoi(argv[2]);int maxk=argc>3?atoi(argv[3]):3;s=t+1;ALL=(1u<<n)-1;assert(n<=20&&t+1<n&&t<=12&&maxk<=s-1);assert(powi(n,t+2)<UINT64_MAX);Space a(t,-1);I lower=0;for(int k=1;k<=maxk;k++){assert(k<=3);cerr<<"solve k="<<k<<"\n";auto f=k==1?a.solve(false,base_lower):k==2?a.solve(false,[](U m){return V(n-run(m));}):a.solve(false,[](U){return V(1);});I v=forwardk(k,a,f);lower+=v;cout<<"k "<<k<<" lower "<<dec(v)<<"\n"<<flush;}cout<<"total lower "<<dec(lower)<<"\n";return 0;}

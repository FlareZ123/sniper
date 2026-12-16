// Evaluate the pinned full-state cube-minus-edge lattice certificate.
#include <bits/stdc++.h>
using namespace std;using ll=long long;using i128=__int128_t;
string dec(i128 x){if(!x)return "0";bool neg=x<0;if(neg)x=-x;string s;while(x){s+=char('0'+x%10);x/=10;}if(neg)s+='-';reverse(s.begin(),s.end());return s;}
i128 power(int h,int k){i128 a=1;while(k--)a*=h;return a;}
struct Group{vector<int>f;int h=1,t2=1;vector<vector<int>>add;vector<int>neg,coset;Group(vector<int> g):f(g){for(int d:f){h*=d;t2*=gcd(2,d);}add.assign(h,vector<int>(h));neg.resize(h);coset.resize(h);for(int a=0;a<h;++a){int x=a,m=1,b=1;for(int d:f){int y=x%d;neg[a]+=m*((d-y)%d);if(d%2==0){coset[a]+=(y%2)*b;b*=2;}x/=d;m*=d;}for(int c=0;c<h;++c){int x=a,y=c,m=1;for(int d:f){add[a][c]+=m*((x%d+y%d)%d);x/=d;y/=d;m*=d;}}}}
 int mul(int k,int a)const{int x=a,m=1,r=0;for(int d:f){int y=(k*(x%d))%d;if(y<0)y+=d;r+=m*y;x/=d;m*=d;}return r;}
};
using Pattern=pair<int,vector<array<int,4>>>;
int main(int argc,char**argv){assert(argc>=3);vector<int>fac;for(int i=2;i<argc;++i)fac.push_back(atoi(argv[i]));Group G(fac);int h=G.h,Q=h-1,n=h*Q;assert(h<=33);ifstream in(argv[1]);assert(in);map<Pattern,i128>hist;int r,div,k;ll coeff;int lines=0;while(in>>r>>div>>k>>coeff){assert(r>=0&&r<=9&&k>=0&&k<=4&&div>=-1&&div<16);vector<array<int,4>>rows(k);for(auto& row:rows)for(int& x:row)in>>x;hist[{div,rows}]+=(i128)coeff*power(h,9-r)*(div>=0?G.t2:1);++lines;}assert(lines==1327);
 vector<i128>M((size_t)n*n);vector<int>a(n),b(n);for(int i=0;i<n;++i){a[i]=1+i/h;b[i]=i%h;}
 for(auto&[pat,v]:hist){if(!v)continue;auto&[mask,rows]=pat;vector<ll>left(n),right(n);for(auto& x:rows){vector<int>A(h),B(h),C(h),D(h);for(int z=0;z<h;++z){A[z]=G.mul(x[0],z);B[z]=G.mul(x[1],z);C[z]=G.mul(x[2],z);D[z]=G.mul(x[3],z);}for(int i=0;i<n;++i){left[i]=h*left[i]+G.neg[G.add[A[a[i]]][B[b[i]]]];right[i]=h*right[i]+G.add[C[a[i]]][D[b[i]]];}}
 if(mask>=0)for(int i=0;i<n;++i){left[i]=G.t2*left[i]+((mask&1?G.coset[a[i]]:0)^(mask&2?G.coset[b[i]]:0));right[i]=G.t2*right[i]+((mask&4?G.coset[a[i]]:0)^(mask&8?G.coset[b[i]]:0));}
 unordered_map<ll,vector<int>>buckets;for(int j=0;j<n;++j)buckets[right[j]].push_back(j);for(int i=0;i<n;++i){auto it=buckets.find(left[i]);if(it!=buckets.end())for(int j:it->second)M[(size_t)i*n+j]+=v;}
 }
 for(int i=0;i<n;++i)for(int j=0;j<n;++j){assert(M[(size_t)i*n+j]>=0&&M[(size_t)i*n+j]<=power(h,9));assert(M[(size_t)i*n+j]==M[(size_t)j*n+i]);}
 vector<ll>T((size_t)n*n);for(int i=0;i<n;++i)for(int c=1;c<h;++c){i128 sum=0;int j0=(c-1)*h;for(int d=0;d<h;++d)sum+=M[(size_t)i*n+j0+d];for(int d=0;d<h;++d){i128 z=sum-M[(size_t)i*n+j0+d];assert(z>=0&&z<=power(h,10)&&z<=LLONG_MAX);T[(size_t)i*n+j0+d]=(ll)z;}}
 i128 z1=0,z2=0;for(int i=0;i<n;++i){z1+=T[(size_t)i*n+i];for(int j=0;j<n;++j)z2+=(i128)T[(size_t)i*n+j]*T[(size_t)j*n+i];}
 vector<ll>F={78688,-303200,527968,-576303,445827,-258279,114791,-39359,10311,-2009,276,-24,1};vector<ll>A={3908,-4224,2304,-912,264,-48,4};i128 z=16*G.t2*G.t2;for(int i=0;i<(int)F.size();++i)z+=(i128)F[i]*power(h,i);for(int i=0;i<(int)A.size();++i)z+=(i128)A[i]*power(h,i)*G.t2;assert(z1==z);
 for(int d:fac)cout<<d<<",";cout<<" h="<<h<<" t2="<<G.t2<<" cube="<<dec(z1)<<" two_sum="<<dec(z2)<<"\n";
}

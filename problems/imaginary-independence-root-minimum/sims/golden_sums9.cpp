#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using R=array<int64_t,4>;using P=pair<U,U>;
U pack(R a){U k=0;for(int i=0;i<4;i++)k+=U(a[i])<<(16*i);return k;}
int main(int argc,char**argv){if(argc!=2)return 2;ifstream in(argv[1],ios::binary);int64_t n,s;R T;in.read((char*)&n,8);in.read((char*)&s,8);in.read((char*)T.data(),32);vector<R>A(n);in.read((char*)A.data(),32*n);assert(s>=4&&s<=6&&n<(1<<20));if(n==0){cout<<"NONE 0\n";return 0;}R lo=A[0],hi=A[0];for(auto a:A)for(int j=0;j<4;j++){lo[j]=min(lo[j],a[j]);hi[j]=max(hi[j],a[j]);}for(int j=0;j<4;j++)assert(s*max(abs(lo[j]),abs(hi[j]))+abs(T[j])<65536);
 auto valid=[&](R a,int k){for(int j=0;j<4;j++)if(T[j]-a[j]<(s-k)*lo[j]||T[j]-a[j]>(s-k)*hi[j])return false;return true;};
 vector<U>K(n);for(int i=0;i<n;i++)K[i]=pack(A[i]);U target=pack(T);vector<P>Q;
 int q=s==6?3:2;uint64_t est=q==2?uint64_t(n)*(n+1)/2:uint64_t(n)*(n+1)*(n+2)/6;
 if(est>50000000){cout<<"TOO_MANY "<<est<<"\n";return 0;}
 Q.reserve(est);for(int i=0;i<n;i++)for(int j=i;j<n;j++){R a;for(int k=0;k<4;k++)a[k]=A[i][k]+A[j][k];if(q==2){if(valid(a,2))Q.emplace_back(K[i]+K[j],U(i)|(U(j)<<20));}else for(int h=j;h<n;h++){R b;for(int k=0;k<4;k++)b[k]=a[k]+A[h][k];if(valid(b,3))Q.emplace_back(K[i]+K[j]+K[h],U(i)|(U(j)<<20)|(U(h)<<40));}}
 sort(Q.begin(),Q.end());Q.erase(unique(Q.begin(),Q.end(),[](P a,P b){return a.first==b.first;}),Q.end());
 auto find=[&](U t)->optional<pair<U,U>>{if(Q.empty())return nullopt;for(int carry=0;carry<=1;carry++){__uint128_t goal=(__uint128_t(t)+(__uint128_t(carry)<<64));size_t i=0,j=Q.size()-1;while(i<=j){auto sum=__uint128_t(Q[i].first)+Q[j].first;if(sum==goal)return pair{Q[i].second,Q[j].second};if(sum<goal)i++;else {if(j==0)break;j--;}}}return nullopt;};
 auto print=[&](pair<U,U> z,int extra){vector<int> idx;if(extra>=0)idx.push_back(extra);for(U b:{z.first,z.second})for(int j=0;j<q;j++)idx.push_back((b>>(20*j))&((1u<<20)-1));R S{};for(auto i:idx)for(int j=0;j<4;j++)S[j]+=A[i][j];assert(S==T);cout<<"HIT "<<Q.size();for(int i:idx)cout<<" "<<i;cout<<"\n";};
 if(s==5){for(int k=0;k<n;k++){if(auto z=find(target-K[k])){print(*z,k);return 0;}}}else if(auto z=find(target)){print(*z,-1);return 0;}cout<<"NONE "<<Q.size()<<"\n";
}

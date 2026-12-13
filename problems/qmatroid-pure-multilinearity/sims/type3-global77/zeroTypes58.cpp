#define main censusD5_main
#include "censusD5_58.cpp"
#undef main
using U=uint64_t;
int main(int argc,char**argv){A=atoi(argv[1]);C=atoi(argv[2]);init();Space rs;for(M x:R)rs.add(x);vector<M>zs;for(int x=1;x<65536;x++)if(all_of(D.begin(),D.end(),[&](M d){return orth(x,d);})&&rs.add(x))zs.push_back(x);auto z=span(zs);cout<<"R "<<A<<" "<<C<<" D "<<Dbasis.size()<<" aut "<<aut.size()<<" zero quotient dim "<<zs.size()<<"\n";
 set<int>ps;for(int a=1;a<16;a++)for(int b=a+1;b<16;b++)ps.insert((1<<a)|(1<<b)|(1<<(a^b)));vector<int> pl(ps.begin(),ps.end());int pid[65536];fill(pid,pid+65536,-1);for(int i=0;i<35;i++)pid[pl[i]]=i;
 vector<U> carriers;for(M n:z)if(n){int counts[5]{};U e=0;int points=0;for(M r:R){int m=n^r;counts[rk[m]]++;if(rk[m]==2){int im=0;for(int p=1;p<16;p++)if(act[m][p])im|=1<<act[m][p];assert(!(points&im));points|=im;e|=1ULL<<pid[im];}}assert(counts[0]==0&&counts[1]==0&&counts[2]>=4&&counts[2]<=5);if(counts[2]==4)assert(pid[65534^points]>=0);carriers.push_back(e);cout<<"z "<<n<<" ranks";for(int i=0;i<5;i++)cout<<" "<<counts[i];cout<<" carriers";for(int i=0;i<35;i++)if(e>>i&1)cout<<" "<<pl[i];cout<<" missing "<<(65534^points)<<"\n";}
 set<pair<U,U>>profiles;for(M m:GL)if(rk[m^I]==4){int cnt[35]{};for(int p=1;p<16;p++){int q=act[m][p];cnt[pid[(1<<p)|(1<<q)|(1<<(p^q))]]++;}U a=0,b=0;for(int i=0;i<35;i++){if(cnt[i])a|=1ULL<<i;if(cnt[i]==3)b|=1ULL<<i;}profiles.insert({a,b});}assert(profiles.size()==1008);
 for(U e:carriers){int cnt[4]{};for(auto [a,b]:profiles)if(!(e&~a))cnt[__builtin_popcountll(b)==0?0:__builtin_popcountll(b)==1?1:2]++;cout<<"profile eligibility "<<cnt[0]<<" "<<cnt[1]<<" "<<cnt[2]<<"\n";}
 if(carriers.size()==3){int cnt=0;U a=carriers[0]|carriers[1]|carriers[2],b=(carriers[0]&carriers[1])|(carriers[0]&carriers[2])|(carriers[1]&carriers[2]);for(auto [x,y]:profiles)if(!(a&~x)&&!(b&~y))cnt++;cout<<"all 3 together "<<cnt<<" distinct planes "<<__builtin_popcountll(a)<<" repeated planes "<<__builtin_popcountll(b)<<"\n";}
}

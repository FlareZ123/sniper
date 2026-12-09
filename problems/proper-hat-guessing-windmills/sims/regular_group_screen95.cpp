#include <bits/stdc++.h>
using namespace std;
struct Group{int q;vector<vector<int>> mult;vector<int> inv,cls,reps;vector<vector<int>> aut;};
Group makeg(string typ){Group g;int q;auto init=[&](int n){q=n;g.q=n;g.mult.assign(n,vector<int>(n));};
 if(typ.size()>1&&typ[0]=='C'&&isdigit(typ[1])&&all_of(typ.begin()+1,typ.end(),[](char c){return isdigit(c); })){init(stoi(typ.substr(1)));for(int x=0;x<q;x++)for(int y=0;y<q;y++)g.mult[x][y]=(x+y)%q;for(int u=1;u<q;u++)if(gcd(u,q)==1){vector<int>a(q);for(int x=0;x<q;x++)a[x]=x*u%q;g.aut.push_back(a);}}
 else if(typ=="V4C5"){init(20);for(int x=0;x<q;x++)for(int y=0;y<q;y++)g.mult[x][y]=((x/4+y/4)%5)*4+((x%4)^(y%4));vector<int> p={1,2,3};do{for(int u=1;u<5;u++){vector<int>a(q);for(int x=0;x<q;x++)a[x]=((x/4*u)%5)*4+(x%4?p[x%4-1]:0);g.aut.push_back(a);}}while(next_permutation(p.begin(),p.end()));}
 else if(typ=="C3C3C2"){init(18);for(int x=0;x<q;x++)for(int y=0;y<q;y++)g.mult[x][y]=(((x/6+y/6)%3)*3+(x/2%3+y/2%3)%3)*2+((x^y)&1);for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)for(int d=0;d<3;d++)if((a*d-b*c)%3){vector<int>p(q);for(int x=0;x<q;x++){int i=x/6,j=x/2%3;p[x]=(((a*i+b*j)%3)*3+(c*i+d*j)%3)*2+(x&1);}g.aut.push_back(p);}}
 else if(typ=="D9"||typ=="D10"){int n=typ=="D9"?9:10;init(2*n);for(int x=0;x<q;x++)for(int y=0;y<q;y++)g.mult[x][y]=((x/2+((x&1)?n-y/2:y/2))%n)*2+((x^y)&1);for(int u=1;u<n;u++)if(gcd(u,n)==1)for(int z=0;z<n;z++){vector<int>a(q);for(int x=0;x<q;x++)a[x]=((u*(x/2)+z*(x&1))%n)*2+(x&1);g.aut.push_back(a);}}
 else if(typ=="D33"){init(18);for(int x=0;x<q;x++)for(int y=0;y<q;y++){int s=x&1;int i=(x/6+(s?3-y/6:y/6))%3,j=(x/2%3+(s?3-y/2%3:y/2%3))%3;g.mult[x][y]=(i*3+j)*2+((x^y)&1);}for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)for(int d=0;d<3;d++)if((a*d-b*c)%3)for(int u=0;u<3;u++)for(int v=0;v<3;v++){vector<int>p(q);for(int x=0;x<q;x++){int i=x/6,j=x/2%3,s=x&1;p[x]=(((a*i+b*j+u*s)%3)*3+(c*i+d*j+v*s)%3)*2+s;}g.aut.push_back(p);}}
 else if(typ=="S3C3"){init(18);for(int x=0;x<q;x++)for(int y=0;y<q;y++){int i=(x/6+((x&1)?3-y/6:y/6))%3,j=(x/2%3+y/2%3)%3;g.mult[x][y]=(i*3+j)*2+((x^y)&1);}for(int a=1;a<3;a++)for(int b=1;b<3;b++)for(int u=0;u<3;u++){vector<int>p(q);for(int x=0;x<q;x++)p[x]=(((a*(x/6)+u*(x&1))%3)*3+b*(x/2%3)%3)*2+(x&1);g.aut.push_back(p);}}
 else if(typ=="Dic5"){init(20);for(int x=0;x<q;x++)for(int y=0;y<q;y++)g.mult[x][y]=((x/2+((x&1)?10-y/2:y/2)+5*(x&y&1))%10)*2+((x^y)&1);for(int u=1;u<10;u++)if(gcd(u,10)==1)for(int z=0;z<10;z++){vector<int>a(q);for(int x=0;x<q;x++)a[x]=((u*(x/2)+z*(x&1))%10)*2+(x&1);g.aut.push_back(a);}}
 else if(typ=="F20"){init(20);int p2[4]={1,2,4,3},sum[4]={0,1,3,2};for(int x=0;x<q;x++)for(int y=0;y<q;y++)g.mult[x][y]=((x/4+p2[x%4]*(y/4))%5)*4+((x+y)%4);for(int u=1;u<5;u++)for(int z=0;z<5;z++){vector<int>a(q);for(int x=0;x<q;x++)a[x]=((u*(x/4)+z*sum[x%4])%5)*4+x%4;g.aut.push_back(a);}}
 else {cerr<<"unknown group";exit(2);}for(int x=0;x<q;x++){assert(g.mult[x][0]==x&&g.mult[0][x]==x);for(int y=0;y<q;y++)for(int z=0;z<q;z++)assert(g.mult[g.mult[x][y]][z]==g.mult[x][g.mult[y][z]]);}
 g.inv.assign(q,-1);g.cls.assign(q,-1);for(int x=0;x<q;x++)for(int y=0;y<q;y++)if(g.mult[x][y]==0)g.inv[x]=y;
 for(int x=0;x<q;x++)assert(g.inv[x]>=0&&g.mult[g.inv[x]][x]==0);
 for(int x=1;x<q;x++)if(g.cls[x]<0){g.cls[x]=g.cls[g.inv[x]]=g.reps.size();g.reps.push_back(x);}for(auto&a:g.aut){set<int>images(a.begin(),a.end());assert(images.size()==q&&*images.begin()==0&&*images.rbegin()==q-1);for(int x=0;x<q;x++)for(int y=0;y<q;y++)assert(a[g.mult[x][y]]==g.mult[a[x]][a[y]]);}
 return g;}
struct R{int D,omega,mn;long long sum,n4,n5;};
int main(int argc,char**argv){string typ=argc>1?argv[1]:"V4C5";Group g=makeg(typ);int q=g.q,r=argc>2?atoi(argv[2]):(q/2-2),s=q-2*r,A=(1<<g.reps.size())-1,F=(1<<q)-1;vector<int> U;for(int u=0;u<=F;u++)if(__builtin_popcount((unsigned)u)==q-r)U.push_back(u);vector<unsigned char>w(F+1);vector<R>rs(A+1);
 vector<vector<int>> perms;for(auto&a:g.aut){vector<int>p;for(int x:g.reps)p.push_back(g.cls[a[x]]);perms.push_back(p);}auto scale=[&](int D,const vector<int>&p){int E=0;for(int i=0;i<(int)p.size();i++)if(D>>i&1)E|=1<<p[i];return E;};
 auto calc=[&](int D){vector<int>N(q);for(int v=0;v<q;v++){N[v]=0;for(int z=0;z<q;z++)if(z!=v){int d=g.mult[g.inv[v]][z];if(D>>g.cls[d]&1)N[v]|=1<<z;}}
 function<bool(int,int)> has=[&](int M,int k){if(k==0)return true;while(__builtin_popcount((unsigned)M)>=k){int v=__builtin_ctz((unsigned)M);M&=M-1;if(has(M&N[v],k-1))return true;}return false;};
 if(has(F,q/s+1))return R{D,q/s+1,0,0,0,0};
 w[0]=0;for(int u=1;u<=F;u++){int v=__builtin_ctz((unsigned)u),t=u&(u-1);w[u]=max<int>(w[t],1+w[t&N[v]]);}
 R a{D,w[F],99,0,0,0};for(int u:U){a.mn=min<int>(a.mn,w[u]);a.sum+=w[u];a.n4+=w[u]>=s;a.n5+=w[u]>s;}return a;};
 vector<pair<long long,int>>good;long long want=(long long)s*U.size();int orbits=0;vector<bool>seen(A+1);seen[0]=seen[A]=true;
 for(int D=1;D<A;D++){if(seen[D])continue;for(auto&p:perms){int E=scale(D,p);seen[E]=seen[A^E]=true;}orbits++;auto a=calc(D);if(a.omega>q/s||a.sum<want)continue;auto b=calc(A^D);if(b.omega>q/s||b.sum<want)continue;rs[D]=a;rs[A^D]=b;good.push_back({min(a.sum,b.sum),D});}
 sort(good.rbegin(),good.rend());cout<<typ<<" q "<<q<<" r "<<r<<" classes "<<g.reps.size()<<" aut "<<g.aut.size()<<" U "<<U.size()<<" orbits "<<orbits<<" complementary orbit pairs "<<good.size()<<"\n";
 map<string,int> expected={{"C18",95},{"C3C3C2",34},{"D9",135},{"S3C3",119},{"D33",50},{"C20",167},{"V4C5",133},{"D10",647},{"Dic5",71},{"F20",143},{"C22",207},{"C24",671}};
 if(r==q/2-2&&expected.count(typ)){assert(orbits==expected.at(typ));assert(good.empty());}
 for(auto z:good)cout<<"survivor mask "<<z.second<<"\n";
}

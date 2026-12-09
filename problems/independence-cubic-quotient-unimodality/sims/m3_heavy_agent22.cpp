#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <set>
using namespace std;
using Poly=array<int,16>;
Poly mul(const Poly&a,const Poly&b){Poly c{};for(int i=0;i<16;i++)if(a[i])for(int j=0;i+j<16;j++)if(b[j])c[i+j]+=a[i]*b[j];return c;}
Poly shift(Poly a){for(int i=15;i>=1;i--)a[i]=a[i-1];a[0]=0;return a;}
Poly add(Poly a,const Poly&b){for(int i=0;i<16;i++)a[i]+=b[i];return a;}
long long tested[2]={}, hits[2]={};
set<array<int,7>> vectors;
void check(const Poly&c,int kind){
    tested[kind]++;
    if(c[7]||c[6]<164||c[6]>172||c[5]<479||c[5]>515||c[4]>558||c[3]>305||c[2]>137)return;
    hits[kind]++;
    array<int,7> v{};copy(c.begin(),c.begin()+7,v.begin());vectors.insert(v);
}
vector<pair<int,Poly>> types;
void comp(int n,int i,Poly p){
    if(n==0){check(p,0);return;}
    for(int j=i;j<(int)types.size();j++)if(types[j].first<=n)
        comp(n-types[j].first,j,mul(p,types[j].second));
}
int masks[3],inside[3],degree[11],adj[11];
Poly pol[2048];
void evaluate(){
    Poly p{};
    for(int s=0;s<16;s++){
        if((s&1)&&(s&14))continue;
        bool ok=true;int forbidden=0;
        for(int i=0;i<3;i++)if(s&(2<<i)){
            if(inside[i]&s){ok=false;break;}forbidden|=masks[i];
        }
        if(!ok)continue;
        int j0=__builtin_popcount((unsigned)s);const Poly&q=pol[2047^forbidden];
        for(int j=0;j+j0<16;j++)p[j+j0]+=q[j];
    }
    check(p,1);
}
void recur(int i){
    if(i==3){evaluate();return;}
    int cap=2-__builtin_popcount((unsigned)inside[i]);
    for(int m=0;m<2048;m++){
        if(__builtin_popcount((unsigned)m)>cap)continue;
        bool ok=true;
        for(int j=0;j<11;j++)if((m>>j&1)&&degree[j]>=3){ok=false;break;}
        if(!ok)continue;
        masks[i]=m;
        for(int j=0;j<11;j++)degree[j]+=m>>j&1;
        recur(i+1);
        for(int j=0;j<11;j++)degree[j]-=m>>j&1;
    }
}
int main(){
    Poly one{};one[0]=1;Poly paths[16];paths[0]=one;paths[1]=one;paths[1][1]=1;
    for(int i=2;i<=15;i++)paths[i]=add(paths[i-1],shift(paths[i-2]));
    for(int i=1;i<=15;i++){
        types.push_back({i,paths[i]});
        if(i>=3)types.push_back({i,add(paths[i-1],shift(paths[i-3]))});
    }
    comp(15,0,one);
    int n;cin>>n;assert(n==13);
    for(int k=0;k<n;k++){
        fill(adj,adj+11,0);fill(degree,degree+11,0);
        int e;cin>>e;assert(e==7||e==8);
        for(int i=0;i<e;i++){
            int u,v;cin>>u>>v;adj[u]|=1<<v;adj[v]|=1<<u;degree[u]++;degree[v]++;
        }
        pol[0]=one;
        for(int s=1;s<2048;s++){
            int u=__builtin_ctz((unsigned)s),rest=s^(1<<u);
            pol[s]=add(pol[rest],shift(pol[rest&~adj[u]]));
        }
        assert(pol[2047][4]>=95&&pol[2047][6]==0);
        for(int z=0;z<8;z++){
            fill(inside,inside+3,0);int b=0;
            for(int i=0;i<3;i++)for(int j=i+1;j<3;j++,b++)if(z>>b&1){
                inside[i]|=2<<j;inside[j]|=2<<i;
            }
            recur(0);
        }
    }
    cout<<"tested "<<tested[0]<<" "<<tested[1]<<" hits "<<hits[0]<<" "<<hits[1]<<" unique vectors "<<vectors.size()<<"\n";
    assert(tested[0]==686&&tested[1]==2415999&&hits[0]==0&&hits[1]==0);
}

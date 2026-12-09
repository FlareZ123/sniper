// Independent direct-codeword and projective-space check, Agent35.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int Q=32;
int mul[Q][Q], inv[Q];
int times(int a,int b){
    int p=0; for(int i=0;i<5;i++) if((b>>i)&1) p^=a<<i;
    for(int i=8;i>=5;i--)if((p>>i)&1)p^=37<<(i-5);
    return p;
}
int brank(const vector<int>& a){
    int p[5]={},r=0;
    for(int x:a)for(int i=4;i>=0;i--)if((x>>i)&1){
        if(p[i])x^=p[i];else{p[i]=x;r++;break;}
    }
    return r;
}
int power(int a,int e){int x=1;for(int i=0;i<e;i++)x=mul[x][a];return x;}
using Matrix=vector<vector<int>>;
void check(const Matrix& g){
    int k=g.size(),n=g[0].size();
    vector<uint64_t> hist(n+1);vector<int> msg(k),word(n),b(5);
    for(int pivot=0;pivot<k;pivot++){
        int total=1;for(int j=pivot+1;j<k;j++)total*=Q;
        for(int z=0;z<total;z++){
            int c=z;fill(msg.begin(),msg.end(),0);msg[pivot]=1;
            for(int j=pivot+1;j<k;j++){msg[j]=c%Q;c/=Q;}
            for(int j=0;j<n;j++){
                word[j]=0;for(int i=0;i<k;i++)word[j]^=mul[msg[i]][g[i][j]];
            }
            for(int j=0;j<5;j++)b[j]=word[j];
            int w=brank(b);for(int j=5;j<n;j++)w+=(word[j]!=0);hist[w]++;
        }
    }
    cout<<"k="<<k<<" n="<<n<<" normalized word weights:";
    for(int w=0;w<=n;w++)if(hist[w])cout<<" "<<w<<":"<<hist[w];cout<<"\n";
    for(int w=0;w<n-k+1;w++)assert(!hist[w]);assert(hist[n-k+1]);
}
int code(array<int,4> v){int x=0;for(int j=0;j<4;j++)x|=v[j]<<(5*j);return x;}
int norm(array<int,4> v){
    for(int x:v)if(x){for(int &y:v)y=mul[y][inv[x]];return code(v);}return 0;
}
array<int,4> proj(int mask){
    array<int,4> v{};
    for(int i=0;i<4;i++)v[i]=((mask>>(i+1))&1)^((mask&1)?1<<(i+1):0);
    return v;
}
int main(){
    for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)mul[a][b]=times(a,b);
    for(int a=1;a<Q;a++){
        for(int b=1;b<Q;b++)if(mul[a][b]==1){assert(!inv[a]);inv[a]=b;}
        assert(inv[a]);
    }
    Matrix g(5,vector<int>(10));
    for(int i=0;i<5;i++){
        g[i][i]=1;for(int s=0;s<5;s++)g[i][5+s]=power(1<<i,1<<s);
    }
    check(g);
    Matrix h={{2,1,0,0,0,6,18,15},{4,0,1,0,0,20,9,31},
              {8,0,0,1,0,2,6,22},{16,0,0,0,1,29,11,18}};
    check(h);
    // Mark forbidden projective points: union of K-spans of binary 3-spaces.
    vector<bool> forbidden(1<<20);int subspaces=0;
    for(int a=1;a<Q;a++)for(int b=a+1;b<Q;b++)for(int c=b+1;c<Q;c++){
        if((a^b)==c)continue;
        array<int,7> ss={a,b,c,a^b,a^c,b^c,a^b^c};sort(ss.begin(),ss.end());
        if(ss[0]!=a||ss[1]!=b)continue;
        int third=0;for(int v:ss)if(v!=a&&v!=b&&v!=(a^b)){third=v;break;}
        if(third!=c)continue;
        subspaces++;auto u=proj(a),v=proj(b),w=proj(c);
        for(int p=0;p<3;p++){
            int total=1;for(int j=p+1;j<3;j++)total*=Q;
            for(int z=0;z<total;z++){
                int q=z,coeff[3]={};coeff[p]=1;
                for(int j=p+1;j<3;j++){coeff[j]=q%Q;q/=Q;}
                array<int,4> x{};
                for(int j=0;j<4;j++)x[j]=mul[coeff[0]][u[j]]^mul[coeff[1]][v[j]]^mul[coeff[2]][w[j]];
                int t=norm(x);assert(t);forbidden[t]=true;
            }
        }
    }
    assert(subspaces==155);vector<int> good;int count=0;
    for(int p=0;p<4;p++){
        int total=1;for(int j=p+1;j<4;j++)total*=Q;
        for(int z=0;z<total;z++){
            int q=z;array<int,4> x{};x[p]=1;
            for(int j=p+1;j<4;j++){x[j]=q%Q;q/=Q;}
            int t=code(x);count++;if(!forbidden[t])good.push_back(t);
        }
    }
    cout<<"Projective space="<<count<<", forbidden planes="<<subspaces<<", eligible singleton directions="<<good.size()<<"\n";
    assert(count==33825&&good.size()==4);
    for(int s=1;s<5;s++){
        array<int,4> x{};for(int j=0;j<4;j++)x[j]=g[j+1][5+s]^g[j+1][5];
        int t=norm(x);assert(find(good.begin(),good.end(),t)!=good.end());
        cout<<"s="<<s<<" normalized vector:";
        for(int j=0;j<4;j++)cout<<" "<<((t>>(5*j))&31);cout<<"\n";
    }
}

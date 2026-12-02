#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Graph=vector<Mask>;
int pc(Mask x){return __builtin_popcount(x);}
int ct(Mask x){return __builtin_ctz(x);}
void edge(Graph& g,int i,int j){g[i]|=Mask(1)<<j;g[j]|=Mask(1)<<i;}
Graph base(int m,uint64_t l,uint64_t r,uint64_t c){
    Graph g(2*m); int e=0;
    for(int i=0;i<m;i++)for(int j=i+1;j<m;j++,e++){
        if(l>>e&1)edge(g,i,j); if(r>>e&1)edge(g,m+i,m+j);
    }
    for(int i=0;i<m;i++){
        edge(g,i,m+i);for(int j=0;j<i;j++)if(c>>(i*(i-1)/2+j)&1)edge(g,i,m+j);
    }
    return g;
}
int literal(const Graph& g,int del=-1){
    Mask full=(Mask(1)<<g.size())-1; if(del>=0)full^=Mask(1)<<del;
    vector<uint8_t> good(full+1);good[0]=1;int best=0;
    for(Mask w=1;w<=full;w++)if(!(w&~full)){
        for(Mask b=full^w;b;b&=b-1){Mask v=g[ct(b)]&w;
            if(v&&!(v&(v-1))&&good[w^v]){good[w]=1;best=max(best,pc(w));break;}
        }
    }
    return best;
}
Graph expand(const Graph& h,int m,int p,int q,int up,int uq){
    Graph g=h;g.resize(2*m+2*p+2*q+up+uq);
    int off=2*m;
    for(int side=0;side<2;side++){
        int a=side?q:p,u=side?uq:up;
        for(int i=0;i<a;i++)edge(g,off+2*i,off+2*i+1);
        for(int j=off;j<off+2*a+u;j++)for(int i=side*m;i<(side+1)*m;i++)edge(g,i,j);
        off+=2*a+u;
    }
    return g;
}
// All-white hub pairs can never receive a first force. Every potentially
// successful state thus has only all-blue and half-white hub pairs. The
// counts of half-white pairs and white singletons specify the orbit exactly.
int compressed(const Graph& h,int m,int p,int q,int up=1,int uq=1,int del=-1){
    Mask full=(Mask(1)<<(2*m))-1;if(del>=0)full^=Mask(1)<<del;
    Mask left=(Mask(1)<<m)-1,right=((Mask(1)<<(2*m))-1)^left;
    int stU=uq+1,stQ=(up+1)*stU,stP=(q+1)*stQ,stW=(p+1)*stP;
    vector<uint8_t> good((size_t(full)+1)*stW);good[0]=1;
    int best=0;
    for(Mask w=0;w<=full;w++)if(!(w&~full))
    for(int a=0;a<=p;a++)for(int b=0;b<=q;b++)
    for(int u=0;u<=up;u++)for(int v=0;v<=uq;v++){
        size_t i=size_t(w)*stW+a*stP+b*stQ+u*stU+v;
        if(!i)continue;
        bool ok=false;Mask x=w&left,y=w&right;
        // A seeded partner can force its own partner iff its role is all blue.
        if(!x && a && good[i-stP])ok=true;
        if(!y && b && good[i-stQ])ok=true;
        // A fully blue pair (or a blue singleton) can force the unique
        // remaining white role vertex.
        if(!ok && x && !(x&(x-1)) && (p>a||up>u) && good[i-size_t(x)*stW])ok=true;
        if(!ok && y && !(y&(y-1)) && (q>b||uq>v) && good[i-size_t(y)*stW])ok=true;
        // Any blue role source sees its H neighbors plus all white hubs
        // on its own side. A force exists iff that total is one.
        for(Mask blue=full^w;blue&&!ok;blue&=blue-1){
            int j=ct(blue);bool L=j<m;Mask z=h[j]&w;
            int hubs=L?a+u:b+v;
            if(!hubs && z && !(z&(z-1)) && good[i-size_t(z)*stW])ok=true;
            if(hubs==1&&!z){
                size_t delta=L?(a?stP:stU):(b?stQ:1);
                if(good[i-delta])ok=true;
            }
        }
        if(ok){good[i]=1;best=max(best,pc(w)+a+b+u+v);}
    }
    return best;
}
int main(){
    long long agreement=0,graphs=0,checks=0;
    // Independently compare compressed and literal recurrences for every
    // m<=2 triangular base and small hub parameters, including deletions.
    for(int m=1;m<=2;m++){
        int K=1<<(m*(m-1)/2);
        for(int l=0;l<K;l++)for(int r=0;r<K;r++)for(int c=0;c<K;c++){
            auto h=base(m,l,r,c);
            for(int p=1;p<=2;p++)for(int q=1;q<=2;q++)for(int up=0;up<=2;up++)for(int uq=0;uq<=2;uq++){
                auto g=expand(h,m,p,q,up,uq);
                for(int del=-1;del<2*m;del++){
                    if(compressed(h,m,p,q,up,uq,del)!=literal(g,del))return 1;
                    agreement++;
                }
            }
        }
    }
    mt19937_64 rng(20261202);
    for(int m=1;m<=6;m++){
        uint64_t K=uint64_t(1)<<(m*(m-1)/2),count=m<=3?K*K*K:(m==4?256:(m==5?64:16));
        for(uint64_t j=0;j<count;j++){
            uint64_t l,r,c;
            if(m<=3){l=j%K;r=j/K%K;c=j/K/K;}
            else {l=rng()&(K-1);r=rng()&(K-1);c=rng()&(K-1);}
            auto h=base(m,l,r,c);
            int b=literal(h),p=max(3,b-m+3),q=p,t=m+p+q+2;
            if(compressed(h,m,p,q)!=t)return 2;checks++;
            for(int v=0;v<2*m;v++){if(compressed(h,m,p,q,1,1,v)>=t)return 3;checks++;}
            // One endpoint deletion and the isolated-hub deletion per side.
            if(compressed(h,m,p-1,q,2,1)>=t)return 4;checks++;
            if(compressed(h,m,p,q-1,1,2)>=t)return 5;checks++;
            if(compressed(h,m,p,q,0,1)>=t)return 6;checks++;
            if(compressed(h,m,p,q,1,0)>=t)return 7;checks++;
            graphs++;
        }
        cout<<"m="<<m<<" cumulative graphs="<<graphs<<" checks="<<checks<<endl;
    }
    cout<<"PASS compressed-literal="<<agreement<<" graphs="<<graphs<<" checks="<<checks<<endl;
}

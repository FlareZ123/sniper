// Build the generated sel30.cpp in this directory before compiling this file.
#define main selective_generated_main
#include "sel30.cpp"
#undef main
using boost::multiprecision::cpp_rational;

// Independent literal ordered active-block oracle: no Plan reverse states,
// no gap correction, and no use of projected DP transitions.
static int literalProfile(const Plan& pl,Q pool,const vector<int>& q){
    Q m=0;int code=0;
    for(int j=0;j<(int)q.size();j++){
        int y=q[j];assert(pool>>y&1);int x=pop(pool&((1u<<y)-1));
        m|=1u<<x;if(y<L)code|=(j+1)<<(3*x);
    }
    return pl.ids[0].at(pl.key(0,m,code));
}
static cpp_rational literalWeight(const Plan&pl,Q pool,const vector<int>&q){
    int i=literalProfile(pl,pool,q);const auto&p=pl.terminal[i];
    cpp_rational w=WK13;w/=WN13[dep(p.mask,pool)][p.ori];
    for(int j=0;j<(int)q.size();j++){w*=E13[j][q[j]];w/=WK13;}
    return w;
}
int main(int argc,char**argv){
    assert(argc>=7);n=atoi(argv[1]);L=atoi(argv[2]);sgn=atoi(argv[3]);int trials=atoi(argv[4]);
    for(int j=5;j<argc;j++){nb[B]=atoi(argv[j]);t+=nb[B++];}
    assert(n<=8&&n>t&&L<=3&&B<=3&&trials>0&&(sgn==1||sgn==-1));
    setup();weights13();mt19937 rng(20261215);U queues=0,rows=0,strict=0;
    for(int b=1;b<=maxb;b++){
        bool used=false;for(int j=0;j<B;j++)used|=nb[j]==b;if(!used)continue;
        int k=n-t+b;for(Q pool:comb[k]){
            int l=pop(pool&LOW);if(!plans[b][l])plans[b][l]=new Plan(b,l);
            Plan&pl=*plans[b][l];assert(pl.k==k);
            for(int trial=0;trial<trials;trial++){
                vector<I> f(pl.K),g(pl.K),x(max(pl.K,pl.M)),y(max(pl.K,pl.M));
                for(I&v:f)v=sgn*(100000+int(rng()%1000000));
                for(int weighted=0;weighted<=1;weighted++){
                    weighted13=weighted;pl.apply(pool,f.data(),g.data(),x.data(),y.data(),[](int,const I*){});
                    vector<cpp_rational> minima(pl.K);vector<bool> have(pl.K,false);
                    vector<int> q;
                    function<cpp_rational(vector<int>&,int)> transfer=[&](vector<int>&a,int h)->cpp_rational{
                        if(!h){cpp_rational v=f[literalProfile(pl,pool,a)];if(weighted)v*=literalWeight(pl,pool,a);return v;}
                        Q occ=ALL^pool;for(int z:a)occ|=1u<<z;cpp_rational sum=0;
                        for(int pref=0;pref<n;pref++){
                            int z=pref;while(z>=0&&(occ>>z&1))--z;if(z<0)continue;
                            int first=a.front();a.erase(a.begin());a.push_back(z);
                            sum+=transfer(a,h-1);a.pop_back();a.insert(a.begin(),first);
                        }
                        return sum;
                    };
                    function<void(Q)> visit=[&](Q avail){
                        if((int)q.size()==b){
                            int i=literalProfile(pl,pool,q);cpp_rational w=literalWeight(pl,pool,q);
                            assert(w>0&&(sgn>0?w<=1:w>=1));
                            cpp_rational v=transfer(q,b);if(weighted)v/=w;
                            if(!have[i]||v<minima[i])minima[i]=v;have[i]=true;queues++;return;
                        }
                        for(Q a=avail;a;a^=low(a)){q.push_back(first(low(a)));visit(avail^low(a));q.pop_back();}
                    };visit(pool);
                    for(int i=0;i<pl.K;i++){
                        assert(have[i]&&sgn*g[i]>0);cpp_rational got=g[i];
                        if(!weighted)assert(got==minima[i]);else assert(got<=minima[i]);
                        if(got<minima[i])strict++;rows++;
                    }
                }
            }
        }
    }
    cout<<"SIGNED_WEIGHT30_LITERAL_PASS queues="<<queues<<" rows="<<rows<<" strict_round="<<strict<<" sign="<<sgn<<"\n";
}

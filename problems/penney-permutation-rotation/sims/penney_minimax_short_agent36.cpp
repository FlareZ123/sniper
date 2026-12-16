#define main previous_main
#include "penney_best_response_short_agent27.cpp"
#undef main

vector<int> comp(vector<int> a){for(int& x:a)x=K-1-x;return a;}
vector<int> digit(string s){vector<int>a;for(char x:s)a.push_back(x-'1');return a;}
vector<int> alt(){vector<int>a;int h=K/2;for(int i=0;i<h;i++){a.push_back(i);a.push_back(h+1+i);}a.push_back(h);return a;}
vector<int> mono(){vector<int>a(K);iota(a.begin(),a.end(),1);a.back()=0;return a;}
int optimal(int id){
    auto a=pats[id].a;
    for(int flip=0;flip<2;flip++){
        vector<int>x=flip?comp(a):a,b;
        if(x==digit("132"))b=digit("213");
        else if(x==digit("213"))b=digit("321");
        else if(x==digit("2341"))b=digit("2134");
        else if(x==digit("14253"))b=digit("12435");
        else if(x==digit("23451"))b=digit("21345");
        else if(x==mono())b=pats[predecessor(findpat(x),K-1)].a;
        else if(K%2 && x==alt())b=pats[predecessor(findpat(x),K/2+1)].a;
        if(!b.empty())return findpat(flip?comp(b):b);
    }
    return rotation(id);
}
int main(int argc,char**argv){
    K=stoi(argv[1]);assert(K>=4&&K<=8);
    fac[0]=1;for(int i=1;i<=20;i++)fac[i]=fac[i-1]*i;
    for(int i=0;i<20;i++){choose_[i][0]=choose_[i][i]=1;for(int j=1;j<i;j++)choose_[i][j]=choose_[i-1][j-1]+choose_[i-1][j];}
    vector<int>a(K);iota(a.begin(),a.end(),0);do{pats.push_back(makepat(a));}while(next_permutation(a.begin(),a.end()));
    long long total=0;
    if(argc>2){
        int id=stoi(argv[2]);assert(0<=id && id<(int)pats.size());
        for(int p=0;p<(int)pats.size();p++)if(p!=id){
            cout<<id<<' '<<p<<" 1 1 1";
            for(int d=1;d<K;d++){
                ll P=0,Q=0;
                for(int x:{id,p})for(int y:{id,p}){
                    ll n=num(x,y,d);if(!n)continue;Enumerator e;ll c=e.run(x,y,d,id,p,n);
                    if(y==id)P+=c;else Q+=c;
                }
                cout<<' '<<P<<' '<<Q;
            }
            cout<<'\n';total++;
        }
        cerr<<"K "<<K<<" initial "<<id<<" all replies "<<total<<"\n";
        return 0;
    }
    for(int id=0;id<(int)pats.size();id++)if(rep(id)){
        int b=optimal(id); vector<int>cand{b};
        int n2=b,n3=b;
        if(K%2 && K>=5 && pats[id].a==alt()){
            n2=predecessor(id,K/2+1);n3=n2;
        }
        if(K==5 && (pats[id].a==mono()||pats[id].a==comp(mono()))){
            int x=findpat(mono());auto p=pats[predecessor(x,K-1)].a;
            n2=findpat(pats[id].a==mono()?p:comp(p));
        }
        for(int p:{n2,n3})if(find(cand.begin(),cand.end(),p)==cand.end())cand.push_back(p);
        for(int p:cand){
            cout<<id<<' '<<p<<' '<<(p==n2)<<' '<<(p==n3)<<' '<<(p==b);
            for(int d=1;d<K;d++){
                ll P=0,Q=0;
                for(int x:{id,p})for(int y:{id,p}){
                    ll n=num(x,y,d);if(!n)continue;Enumerator e;ll c=e.run(x,y,d,id,p,n);
                    if(y==id)P+=c;else Q+=c;
                }
                cout<<' '<<P<<' '<<Q;
            }
            cout<<'\n';total++;
        }
    }
    cerr<<"K "<<K<<" pairs "<<total<<"\n";
}

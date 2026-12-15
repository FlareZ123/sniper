// Independent monotone RUP verifier; all deletion lines ignored.
// A clause is accepted only if it is already present or UCP under its
// negation contradicts the original CNF plus previously verified clauses.
// In particular an "i" input marker in the solver trace confers no trust.
#include <algorithm>
#include <cassert>
#include <fstream>
#include <iostream>
#include <sstream>
#include <unordered_set>
#include <vector>
using namespace std;
struct Hash {
    size_t operator()(vector<int> const& v) const {
        size_t h=0xcbf29ce484222325ULL;
        for(int x:v){h^=x;h*=1099511628211ULL;}return h;
    }
};
struct Check {
    int n; vector<vector<int>> clauses,watch;
    vector<signed char> a;vector<int> trail;
    size_t head=0;bool conflict=false;
    unordered_set<vector<int>,Hash> known;
    explicit Check(int n):n(n),watch(2*n+2),a(n+1,0){}
    int idx(int x){assert(x&&x>=-n&&x<=n);return 2*abs(x)+(x<0);}
    int val(int x){return x>0?a[x]:-a[-x];}
    bool assign(int x){
        if(val(x))return val(x)>0;
        a[abs(x)]=x>0?1:-1;trail.push_back(x);return true;
    }
    bool propagate(){
        while(head<trail.size()){
            int x=-trail[head++];auto &v=watch[idx(x)];size_t j=0;
            for(size_t i=0;i<v.size();i++){
                int k=v[i];auto &c=clauses[k];assert(c.size()>=2);
                if(c[0]!=x)swap(c[0],c[1]);assert(c[0]==x);
                if(val(c[1])>0){v[j++]=k;continue;}
                size_t t=2;while(t<c.size()&&val(c[t])<0)t++;
                if(t<c.size()){swap(c[0],c[t]);watch[idx(c[0])].push_back(k);continue;}
                v[j++]=k;
                if(!assign(c[1])){
                    while(++i<v.size())v[j++]=v[i];
                    v.resize(j);return false;
                }
            }
            v.resize(j);
        }
        return true;
    }
    void rollback(size_t sz){
        while(trail.size()>sz){a[abs(trail.back())]=0;trail.pop_back();}
        head=sz;
    }
    bool rup(vector<int> const& c){
        if(conflict)return true;
        size_t sz=trail.size();bool ok=true;
        for(int x:c){if(!assign(-x)){ok=false;break;}}
        if(ok)ok=propagate();
        rollback(sz);return !ok;
    }
    static bool normalize(vector<int>&c){
        sort(c.begin(),c.end());c.erase(unique(c.begin(),c.end()),c.end());
        for(int x:c)if(binary_search(c.begin(),c.end(),-x))return false;
        return true;
    }
    void insert(vector<int> c){
        if(conflict)return;
        for(int x:c)assert(x&&x>=-n&&x<=n);
        if(!normalize(c)||!known.insert(c).second)return;
        int k=clauses.size();
        if(c.empty()){conflict=true;return;}
        if(c.size()==1){
            int x=c[0];clauses.push_back(move(c));
            conflict=!assign(x)||!propagate();return;
        }
        // At root put the two least false literals in the watched positions.
        for(int j=0;j<2;j++){
            auto it=max_element(c.begin()+j,c.end(),[&](int x,int y){return val(x)<val(y);});
            swap(c[j],*it);
        }
        int x=c[0],y=c[1];
        clauses.push_back(move(c));watch[idx(x)].push_back(k);watch[idx(y)].push_back(k);
        if(val(x)<0)conflict=true;
        else if(val(x)==0&&val(y)<0)conflict=!assign(x)||!propagate();
    }
};
int main(int argc,char**argv){
    assert(argc==3);
    ifstream f(argv[1]);string t,s;int n,m;
    assert(f>>t>>s>>n>>m);assert(t=="p"&&s=="cnf"&&n>0&&m>0);
    Check c(n);
    for(int i=0;i<m;i++){
        vector<int>v;int x;bool end=false;
        while(f>>x){if(!x){end=true;break;}assert(x>=-n&&x<=n);v.push_back(x);}
        assert(end);c.insert(v);
    }
    assert(!(f>>t));
    cerr<<"input "<<m<<" stored "<<c.clauses.size()<<" root "<<c.trail.size()<<" conflict "<<c.conflict<<endl;
    if(c.conflict){cout<<"VERIFIED base UCP\n";return 0;}
    ifstream p(argv[2]);assert(p.good());
    int line=0,steps=0,input=0;
    while(getline(p,t)){
        line++;if(t.empty())continue;
        istringstream ss(t);ss>>s;if(s=="d")continue;
        bool is_input=s=="i";vector<int>v;bool end=false;
        if(!is_input){
            size_t pos=0;int x=stoi(s,&pos);assert(pos==s.size());
            if(x){assert(x>=-n&&x<=n);v.push_back(x);}else end=true;
        }
        int x;
        if(!end)while(ss>>x){if(!x){end=true;break;}assert(x>=-n&&x<=n);v.push_back(x);}
        assert(end&&!(ss>>s));
        if(!Check::normalize(v)||c.known.count(v))continue;
        if(!c.rup(v)){
            cerr<<"NOT RUP line "<<line<<" input "<<is_input<<endl;return 2;
        }
        c.insert(v);steps++;input+=is_input;
        if(c.conflict){
            cout<<"VERIFIED line "<<line<<" RUP additions "<<steps<<" derived inputs "<<input<<endl;
            return 0;
        }
    }
    cerr<<"No contradiction\n";return 1;
}

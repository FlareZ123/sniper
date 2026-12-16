// Independent integer weighted-deficit search for full 4..9-hit IRDCS.
// Agent104, 2026-12-14. No floating point arithmetic enters the proof search.
// Usage: boundary104_search boundary104_deficits.json n [seconds] [dump-prefix]
// Only moduli d>n/9 are allowed: this is boundary-window ABSENCE, not all IRDCS.
// SAT is independently checked from full residue classes. UNSAT is printed
// only after exhaustive deterministic branching. A time limit yields UNKNOWN.

#include <algorithm>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <iterator>
#include <limits>
#include <numeric>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>

using I = std::int64_t;
using U = std::uint64_t;
using Bits = std::vector<U>;

static void require(bool p, const char* message) {
    if (!p) throw std::runtime_error(message);
}
static void setbit(Bits& b, int i) { b.at(i / 64) |= U(1) << (i % 64); }
static bool bit(const Bits& b, int i) { return (b.at(i / 64) >> (i % 64)) & 1; }
static bool empty(const Bits& b) {
    return std::all_of(b.begin(), b.end(), [](U x) { return x == 0; });
}
static void unite(Bits& a, const Bits& b) {
    require(a.size() == b.size(), "bitset size mismatch");
    for (std::size_t j=0; j<a.size(); ++j) a[j] |= b[j];
}
static void remove(Bits& a, const Bits& b) {
    require(a.size() == b.size(), "bitset size mismatch");
    for (std::size_t j=0; j<a.size(); ++j) a[j] &= ~b[j];
}
static int intersection_size(const Bits& a, const Bits& b) {
    int total=0;
    for (std::size_t j=0; j<a.size(); ++j) total += __builtin_popcountll(a[j] & b[j]);
    return total;
}
template<class Fn> static void each(const Bits& b, Fn f) {
    for (std::size_t j=0; j<b.size(); ++j) {
        U word=b[j];
        while (word) {
            unsigned k=__builtin_ctzll(word);
            word &= word-1;
            f(int(64*j+k));
        }
    }
}

struct Input { std::vector<I> half; I declared_slack; };

// A deliberately small exact reader for the fixed, flat certificate schema.
// It rejects absent keys, malformed integers and extra/missing weights.
static Input read_input(const std::string& path, int n) {
    std::ifstream in(path);
    require(bool(in), "could not open weight certificate");
    std::string text((std::istreambuf_iterator<char>(in)), {});
    std::string key="\""+std::to_string(n)+"\"";
    auto keypos=text.find(key);
    require(keypos != std::string::npos, "requested n absent from certificate");
    require(text.find(key, keypos+key.size()) == std::string::npos, "duplicate n key");
    auto first=text.find('{',keypos), last=text.find('}',first);
    require(first != std::string::npos && last != std::string::npos, "malformed object");
    std::string object=text.substr(first,last-first+1);
    auto weightpos=object.find("\"weights\""), slackpos=object.find("\"slack\"");
    require(weightpos != std::string::npos && slackpos != std::string::npos, "missing field");
    auto begin=object.find('[',weightpos), end=object.find(']',begin);
    require(begin != std::string::npos && end != std::string::npos, "malformed weight array");
    std::string numbers=object.substr(begin+1,end-begin-1);
    std::replace(numbers.begin(),numbers.end(),',',' ');
    std::istringstream parser(numbers);
    Input out;
    I x;
    while (parser >> x) out.half.push_back(x);
    require(parser.eof(), "malformed integer weight");
    require(int(out.half.size()) == (n+1)/2, "wrong symmetric half length");
    auto colon=object.find(':',slackpos);
    require(colon != std::string::npos, "missing slack value");
    std::istringstream slackparser(object.substr(colon+1));
    require(bool(slackparser >> out.declared_slack), "malformed slack integer");
    for (I v:out.half) require(-1000000000LL <= v && v <= 1000000000LL, "weight exceeds safe range");
    return out;
}

struct Row {
    int d, a, midx;
    std::vector<int> points;
    Bits mask;
    I weight, cost;
};

struct Search {
    int n, rowwords, pointwords;
    std::vector<I> weight, capacity;
    std::vector<int> moduli;
    std::vector<Row> rows;
    std::vector<Bits> bypoint, bymod, conflict;
    I initial_slack=0;
    U nodes=0, budget_prunes=0, lower_prunes=0, empty_point_prunes=0;
    U costly_rows_removed=0, omitted_moduli=0;
    int maxdepth=0;
    double seconds;
    std::chrono::steady_clock::time_point started;
    std::vector<int> stack, solution;

    Search(int order, const Input& data, double limit):n(order),seconds(limit) {
        require(n>=1 && n<=10000, "unsupported n");
        pointwords=(n+63)/64;
        weight.resize(n);
        for (int i=0;i<n;++i) weight[i]=data.half.at(std::min(i,n-1-i));

        // Generate every full residue class independently from the weights.
        // Iterate all moduli below n and reject only the explicit band/size.
        for (int d=2;d<n;++d) {
            if (9*d<=n) continue;
            int mi=int(moduli.size());
            std::vector<Row> current;
            I cap=0;
            for (int a=0;a<d;++a) {
                std::vector<int> points;
                I w=0;
                for (int i=a;i<n;i+=d) {points.push_back(i); w+=weight[i];}
                if (points.size()<4 || points.size()>9) continue;
                Bits mask(pointwords,0);
                for (int i:points) setbit(mask,i);
                current.push_back({d,a,mi,std::move(points),std::move(mask),w,0});
                cap=std::max(cap,w);
            }
            if (current.empty()) continue;
            moduli.push_back(d);
            capacity.push_back(cap);
            for (Row& r:current) {r.cost=cap-r.weight; require(r.cost>=0,"negative row cost"); rows.push_back(std::move(r));}
        }
        rowwords=(int(rows.size())+63)/64;
        bypoint.assign(n,Bits(rowwords,0));
        bymod.assign(moduli.size(),Bits(rowwords,0));
        for (int i=0;i<int(rows.size());++i) {
            for (int p:rows[i].points) setbit(bypoint[p],i);
            setbit(bymod[rows[i].midx],i);
        }
        conflict.assign(rows.size(),Bits(rowwords,0));
        for (int i=0;i<int(rows.size());++i) {
            conflict[i]=bymod[rows[i].midx];
            for (int p:rows[i].points) unite(conflict[i],bypoint[p]);
        }
        I total_cap=std::accumulate(capacity.begin(),capacity.end(),I(0));
        I total_weight=std::accumulate(weight.begin(),weight.end(),I(0));
        initial_slack=total_cap-total_weight;
        require(initial_slack==data.declared_slack,"stored slack does not match independent reconstruction");
        int initial_allowed=0, mandatory=0;
        for (const Row& r:rows) initial_allowed += (r.cost<=initial_slack);
        for (I cap:capacity) mandatory += (cap>initial_slack);
        std::cout << "n="<<n<<" full_rows="<<rows.size()<<" moduli="<<moduli.size()
                  <<" total_capacity="<<total_cap<<" point_weight="<<total_weight
                  <<" slack="<<initial_slack<<" initial_allowed="<<initial_allowed
                  <<" mandatory="<<mandatory<<std::endl;
    }

    void dump(const std::string& prefix) const {
        std::ofstream out(prefix+"-rows.tsv");
        require(bool(out),"could not create row audit");
        out << "id\td\ta\tk\tweight\tcapacity\tcost\tpoints_zero_based\n";
        for (std::size_t i=0;i<rows.size();++i) {
            const Row& r=rows[i];
            out<<i<<'\t'<<r.d<<'\t'<<r.a<<'\t'<<r.points.size()<<'\t'<<r.weight<<'\t'
               <<capacity[r.midx]<<'\t'<<r.cost<<'\t';
            for (std::size_t j=0;j<r.points.size();++j) out<<(j?",":"")<<r.points[j];
            out<<'\n';
        }
    }

    enum Verdict { UNSAT, SAT, UNKNOWN };

    // At every node, every possible completion uses only avail rows and has
    // total remaining selected-row/omitted-modulus cost exactly budget.
    Verdict dfs(Bits uncovered, Bits avail, Bits closed, I budget, int depth) {
        ++nodes;
        maxdepth=std::max(maxdepth,depth);
        if ((nodes&4095)==0 && elapsed()>seconds) return UNKNOWN;
        if (budget<0) {++budget_prunes; return UNSAT;}

        // Repeat exact nonnegative-cost reductions to a fixed point.
        bool again=true;
        while (again) {
            again=false;
            each(avail,[&](int i) {
                if (rows[i].cost>budget) {
                    avail[i/64] &= ~(U(1)<<(i%64));
                    ++costly_rows_removed;
                }
            });
            for (int m=0;m<int(moduli.size());++m) {
                if (bit(closed,m)) continue;
                if (intersection_size(avail,bymod[m])==0) {
                    setbit(closed,m); // This modulus is now necessarily omitted.
                    budget-=capacity[m];
                    ++omitted_moduli;
                    if (capacity[m]>0) again=true;
                }
            }
            if (budget<0) {++budget_prunes; return UNSAT;}
        }

        if (empty(uncovered)) {
            require(budget==0,"completed cover violates exact deficit identity");
            solution=stack;
            return SAT;
        }

        // Every remaining modulus either is omitted at cost f_d, or chooses
        // one available row. Sum their separate minimum costs for a lower bound.
        I lower=0;
        for (int m=0;m<int(moduli.size());++m) {
            if (bit(closed,m)) continue;
            I best=capacity[m];
            for (int j=0;j<rowwords;++j) {
                U word=avail[j]&bymod[m][j];
                while (word) {
                    int r=64*j+__builtin_ctzll(word); word&=word-1;
                    best=std::min(best,rows[r].cost);
                }
            }
            lower+=best;
        }
        if (lower>budget) {++lower_prunes; return UNSAT;}

        // Exhaustive branching: cover an uncovered point, or satisfy a modulus
        // whose omission cost exceeds the remaining budget. Choose the fewest
        // options; ties go to the earliest point, then earliest modulus.
        int bestcount=std::numeric_limits<int>::max();
        const Bits* branch=nullptr;
        for (int p=0;p<n;++p) if (bit(uncovered,p)) {
            int count=intersection_size(avail,bypoint[p]);
            if (count==0) {++empty_point_prunes; return UNSAT;}
            if (count<bestcount) {bestcount=count; branch=&bypoint[p];}
        }
        for (int m=0;m<int(moduli.size());++m) if (!bit(closed,m) && capacity[m]>budget) {
            int count=intersection_size(avail,bymod[m]);
            require(count>0,"empty unclosed mandatory modulus");
            if (count<bestcount) {bestcount=count; branch=&bymod[m];}
        }
        require(branch!=nullptr,"uncovered point without branch");
        Bits options=avail;
        for (int j=0;j<rowwords;++j) options[j]&=(*branch)[j];
        for (int j=0;j<rowwords;++j) {
            U word=options[j];
            while (word) {
                int ri=64*j+__builtin_ctzll(word); word&=word-1;
                const Row& r=rows[ri];
                require(!bit(closed,r.midx),"available row has closed modulus");
                require(r.cost<=budget,"branch row exceeds budget");
                Bits next_uncovered=uncovered, next_avail=avail, next_closed=closed;
                remove(next_uncovered,r.mask);
                remove(next_avail,conflict[ri]);
                setbit(next_closed,r.midx);
                stack.push_back(ri);
                Verdict v=dfs(std::move(next_uncovered),std::move(next_avail),
                              std::move(next_closed),budget-r.cost,depth+1);
                stack.pop_back();
                if (v!=UNSAT) return v;
            }
        }
        return UNSAT;
    }

    double elapsed() const {
        return std::chrono::duration<double>(std::chrono::steady_clock::now()-started).count();
    }

    void verify_solution() const {
        std::vector<int> cover(n,0), used(n,0);
        I cost=0;
        for (int ri:solution) {
            const Row& r=rows.at(ri);
            require(r.d>1 && 9*r.d>n && 0<=r.a && r.a<r.d,"invalid selected row");
            require(used[r.d]++==0,"repeated selected modulus");
            int k=0;
            for (int x=0;x<n;++x) if (x%r.d==r.a) {++cover[x]; ++k;}
            require(4<=k && k<=9,"invalid selected row size");
            cost+=r.cost;
        }
        for (int m=0;m<int(moduli.size());++m) if (!used[moduli[m]]) cost+=capacity[m];
        require(std::all_of(cover.begin(),cover.end(),[](int c){return c==1;}),"not an exact cover");
        require(cost==initial_slack,"solution deficit identity mismatch");
    }

    Verdict run() {
        Bits uncovered(pointwords,0), avail(rowwords,0), closed((moduli.size()+63)/64,0);
        for (int i=0;i<n;++i) setbit(uncovered,i);
        for (int i=0;i<int(rows.size());++i) setbit(avail,i);
        started=std::chrono::steady_clock::now();
        Verdict result=dfs(std::move(uncovered),std::move(avail),std::move(closed),initial_slack,0);
        if (result==SAT) verify_solution();
        std::cout<<"verdict="<<(result==UNSAT?"UNSAT":result==SAT?"SAT":"UNKNOWN")
                 <<" nodes="<<nodes<<" maxdepth="<<maxdepth<<" budget_prunes="<<budget_prunes
                 <<" lower_prunes="<<lower_prunes<<" empty_point_prunes="<<empty_point_prunes
                 <<" costly_rows_removed="<<costly_rows_removed<<" omitted_moduli="<<omitted_moduli
                 <<" seconds="<<elapsed()<<std::endl;
        if (result==SAT) for (int ri:solution)
            std::cout<<"selected d="<<rows[ri].d<<" a="<<rows[ri].a<<" k="<<rows[ri].points.size()<<'\n';
        return result;
    }
};

int main(int argc, char** argv) {
    try {
        require(argc>=3 && argc<=5,"usage: boundary104_search weights.json n [seconds] [dump-prefix]");
        int n=std::stoi(argv[2]);
        double limit=argc>=4?std::stod(argv[3]):60.0;
        require(limit>0,"time limit must be positive");
        Input input=read_input(argv[1],n);
        Search search(n,input,limit);
        if (argc>=5) search.dump(argv[4]);
        auto result=search.run();
        return result==Search::UNKNOWN?2:0;
    } catch (const std::exception& e) {
        std::cerr<<"ERROR: "<<e.what()<<'\n'; return 1;
    }
}
